# module "lambda" {
#   source = "../modules/Lambda"
#   # image_uri     = "Image-uri-of-lambda" # required when the package_type="Image"
#   s3_bucket     = "lambda-bucket"
#   s3_bucket_key = "lambda-bucket/key"
#   name          = "lambda-function-test"
#   handler       = "index.test" # required when the package_type="zip"
#   runtime       = "nodejs18.x" # required when the package_type="zip"
#   package_type  = "Zip"        # valid values are "Image" and "zip" use according to the requirement
#   memory_size = 128
#   timeout     = 300 # Amount of run time of Lambda Function in seconds
#   description = "description of Lambda function"

#   ingress = [{
#     port        = 80,
#     description = "HTTP from anywhere",
#     protocol    = "tcp",
#     cidr_blocks = ["0.0.0.0/0"]
#   }]

#     egress = [{
#     port        = 80,
#     description = "HTTP from anywhere",
#     protocol    = "tcp",
#     cidr_blocks = ["0.0.0.0/0"]
#   }]

# #### Lambda Environment Variables ####  
#   environment_variables = {
#     "env_var1" = "value1",
#     "env_var2" = "value2"
#   }

#   #### IAM role settings for Lambda ####
#   policy_arn = ["arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"]

#   #### Function URL settings ####
#   authorization_type = "NONE" # Valid valuse are 'NONE' or 'AWS_IAM'

#   #### VPC Configs ####
#   vpc_id         = module.vpc.vpc_id
#   vpc_subnet_ids = module.vpc.private_subnets

#   #### Lambda layer ####
#   lambda_layer             = false
#   compatible_architectures = ["x86_64"]
# }