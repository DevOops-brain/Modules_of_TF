# module "public_apigw" {
#   source = "../modules/API_Gateway"
#   Environment  = "env-name"
#   maintainer   = "vb"
#   project_name = "your-project-name"
#   service_name = "public-api-gtw"
#   stage_name = "env-name"
#   endpoint_configuration = "REGIONAL"
#   xray_tracing = true
#   domain_name = ""
#   json_file_path = data.template_file.public_api_spec.rendered
#   tag-project_name = "your-project-name" #this argument is for tags
#   depends_on = [ module.lambda ]
#   function_names = [module.lambda.function_name, module.lambda.function_name]# names of the functions which will be used as a trigger in API Gateway. 
# }

# This block is used to reference JSON file of API Gateway. (which consists of all configurations of API Gateway.)
  data "template_file" "api_spec" {
    template = file("${path.module}/API_GTW_JSON/apigtw_public_config.json")

    #Lambda arn which will be used as trigger for api:
    #These variables are used in JSON files, to avoid static arn value of lambda
    # It is present in "uri" argument of "x-amazon-apigateway-integration" section.
    #In this module of API gateway, there are only two integrations of Lambda shown, so there are two variables of their individual name.
    vars = {
      lambda_1_arn = module.lambda.lambda_arn
      lambda_2_arn = module.lambda.lambda_arn
    }
  }

#   module "private_apigw" {
#   source = "../modules/API_Gateway"
#   Environment  = "env-name"
#   maintainer   = "vb"
#   project_name = "your-project-name"
#   service_name = "private-api-gtw"
#   stage_name = "env-name"
#   endpoint_configuration = "PRIVATE"
#   vpc_endpoint_ids       = ["vpc-endpoint-id"] # this variable is present in the case of private api gateway type only.
#   xray_tracing = true
#   domain_name = ""
#   tag-project_name = "your-project-name"
#   # lambda_ses_email_arn = module.goyoyaku_ses_email_lambda.lambda_arn
#   # lambda_sns_message_arn = module.goyoyaku_sns_message_lambda.lambda_arn
#   json_file_path = data.template_file.api_spec.rendered
#   function_names = [module.lambda.function_name, module.lambda.function_name] # names of the functions which will be used as a trigger in API Gateway. 
# }

locals {
  common_api_configs = [{
    Environment  = "env-name"
    maintainer   = "vb"
    project_name = "your-project-name"
  }]

  api_configs = [
    {
      service_name = "public-api-gtw"
      stage_name = "env-name"
      endpoint_configuration = "REGIONAL"
      xray_tracing = true
      domain_name = ""
      json_file_path = data.template_file.public_api_spec.rendered
      tag-project_name = "your-project-name" #this argument is for tags
      depends_on = [ module.lambda.function_name ]
      function_names = [module.lambda.function_name, module.lambda.function_name]
    },
    {
      service_name = "private-api-gtw"
      stage_name = "env-name"
      endpoint_configuration = "PRIVATE"
      xray_tracing = true
      domain_name = ""
      json_file_path = data.template_file.public_api_spec.rendered
      tag-project_name = "your-project-name" #this argument is for tags
      depends_on = [ module.lambda.function_name ]
      function_names = [module.lambda.function_name, aws_lambda_function.lambda.function_name]
    }
  ]

  api_configs_merged = [for config in local.api_configs : merge(local.common_api_configs, config)]

  api_configs_map = { for config in local.api_configs_merged : config.name => config }

}

module "apigw" {
  for_each = local.api_configs_map
  source = "../modules/API_Gateway"
  Environment = each.value.Environment
  maintainer = each.value.maintainer
  project_name = each.value.project_name
  service_name = each.value.service_name
  stage_name = each.value.stage_name
  endpoint_configuration = each.value.endpoint_configuration
  xray_tracing = each.value.xray_tracing
  domain_name = each.value.domain_name
  json_file_path = each.value.json_file_path
  tag-project_name = each.value.tag-project_name
  depends_on = each.value.depends_on
  function_names = each.value.function_names
}
