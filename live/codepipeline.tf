# There are two separate sub-modules for 'codepipeline' and 'codebuild'. So, in live folder/file it will be created and referenced separately.
# For creating pipeline, codebuild projects should be created first so that they can be referenced in the pipeline stages.
# Examples of vpc_config and environment variables in codebuild project are given in the second object of codebuild project.
# For creating stages in pipeline, there is one dynamic list(object), where each object in the list will represent the stages. mention the stages in order, in which the pipeline needs to be created.
# All the arguments inside the stage object, should be handled from your side, according to the different stages.
# The variables environment | project_name | vendor are being passed through variables (i.e default value or tfvars) but if you want separate value to be passed for each object, then change it to each.value.{name_of_variable} 

locals {
  codebuild_config = [{
    identifier                  = "codebuild-1"
    build_compute_type          = "BUILD_GENERAL1_SMALL"
    build_environment_image     = "aws/codebuild/standard:6.0"
    build_environment_type      = "LINUX_CONTAINER"
    image_pull_credentials_type = "CODEBUILD"
    privileged_mode             = "true"

    artifact_type = "CODEPIPELINE"

    source_type        = "CODEPIPELINE"
    buildspec_filename = "buildspec.yml"

    codebuild_role_policy_arn = ["arn:aws:iam::aws:policy/AWSLambda_FullAccess"]

    vpc_config           = []
    environment_variable = []
    },
    {
      identifier                  = "codebuild-2"
      build_compute_type          = "BUILD_GENERAL1_SMALL"
      build_environment_image     = "aws/codebuild/standard:6.0"
      build_environment_type      = "LINUX_CONTAINER"
      image_pull_credentials_type = "CODEBUILD"
      privileged_mode             = "true"

      artifact_type = "CODEPIPELINE"

      source_type        = "CODEPIPELINE"
      buildspec_filename = "buildspec.yml"

      codebuild_role_policy_arn = ["arn:aws:iam::aws:policy/AWSLambda_FullAccess"]

      vpc_config = [
        {
          vpc_id             = "vpc-0d3a0d8d2768cf858",
          subnets            = ["subnet-0ab445b498b840795", "subnet-037229c5fb9059d30"],
          security_group_ids = ["sg-0cb0040e56a56548b"]
        }
      ]
      environment_variable = [
        {
          name  = "ENV-1",
          value = "Value-1",
          type  = "PLAINTEXT"
        },
        {
          name  = "ENV-2",
          value = "value-2",
          type  = "PLAINTEXT"
        }
      ]
  }]
  codebuild_configs_map = { for idx, config in local.codebuild_config : config.identifier => config }
}

# codebuild module

module "codebuild" {
  for_each = local.codebuild_configs_map
  source   = "../modules/codebuild"

  #------------------------------------
  identifier = each.value.identifier
  Environment = var.environment                         
  vendor = var.vendor                                   
  project_name = var.project_name                       

  #----------- codebuild_project.tf ----------
  build_compute_type          = each.value.build_compute_type
  build_environment_image     = each.value.build_environment_image
  build_environment_type      = each.value.build_environment_type
  image_pull_credentials_type = each.value.image_pull_credentials_type
  privileged_mode             = each.value.privileged_mode
  environment_variable        = each.value.environment_variable
  artifact_type               = each.value.artifact_type
  source_type                 = each.value.source_type
  buildspec_filename          = each.value.buildspec_filename
  vpc_config                  = each.value.vpc_config

  #---------- codebuild_role.tf ---------------
  codebuild_role_policy_arn = each.value.codebuild_role_policy_arn


}


# codepipeline variables

locals {
  pipeline_configs = [{
    identifier = "pipeline"
    #------------ artifact_bucket.tf ---------------
    required_artifact_bucket = true

    #------------ codepipeline_role.tf -------------
    pipeline_role_policy_arn = ["arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess"]

    #------------ codepipeline.tf ------------------
    pipeline_type  = "V1"
    execution_mode = "SUPERSEDED"
    stages = [
      {
        stage_name = "SourceStage"
        actions = [
          {
            action_name      = "Source"
            category         = "Source"
            owner            = "AWS"
            provider         = "CodeStarSourceConnection"
            output_artifacts = ["source_output"]
            configuration = {
              ConnectionArn    = module.codebuild["codebuild-1"].codestarsourceconnectionArn
              FullRepositoryId = "my-organization/example"
              BranchName       = "main"
            }
          }
        ]
      },
      {
        stage_name = "BuildStage"
        actions = [
          {
            action_name      = "Build-Action-1"
            category         = "Build"
            owner            = "AWS"
            provider         = "CodeBuild"
            input_artifacts  = ["source_output"]
            output_artifacts = ["build_output-1"]
            configuration = {
              ProjectName = module.codebuild["codebuild-1"].codebuild_name
            }
          },
          {
            action_name      = "Build-Action-2"
            category         = "Build"
            owner            = "AWS"
            provider         = "CodeBuild"
            input_artifacts  = ["source_output"]
            output_artifacts = ["build_output-2"]
            configuration = {
              ProjectName = module.codebuild["codebuild-2"].codebuild_name
            }
          }
        ]
      },
      {
        stage_name = "ApprovalStage"
        actions = [
          {
            action_name   = "Approval"
            category      = "Approval"
            owner         = "AWS"
            provider      = "Manual"
            configuration = {}
          }
        ]
      },
      {
        stage_name = "DeployStage"
        actions = [
          {
            action_name     = "Deploy"
            category        = "Deploy"
            owner           = "AWS"
            provider        = "CloudFormation"
            input_artifacts = ["build_output-2"]
            configuration = {
              ActionMode   = "REPLACE_ON_FAILURE"
              Capabilities = "CAPABILITY_AUTO_EXPAND,CAPABILITY_IAM"
              StackName    = "MyStack"
              TemplatePath = "build_output::template.yaml"
            }
          }
        ]
      }
    ]
  }]

  pipeline_configs_map = { for idx, config in local.pipeline_configs : config.identifier => config }
}

# codepipeline module

module "pipeline" {
  source   = "../modules/pipeline"
  for_each = local.pipeline_configs_map

  identifier = each.value.identifier
  Environment = var.environment                         
  vendor = var.vendor                                   
  project_name = var.project_name                       
  #------------- artifact_bucket.tf --------------
  required_artifact_bucket = each.value.required_artifact_bucket

  #------------- codepipeline_role.tf ------------
  pipeline_role_policy_arn = each.value.pipeline_role_policy_arn
  pipeline_type            = each.value.pipeline_type
  execution_mode           = each.value.execution_mode
  stages                   = each.value.stages
}

