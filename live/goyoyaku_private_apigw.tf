# module "goyoyaku_private_apigw" {
#   source = "../modules/API_Gateway"
#   Environment  = "dev"
#   maintainer   = "vb"
#   project_name = "goyoyakumenu"
#   service_name = "private-api-gtw"
#   stage_name = "dev"
#   endpoint_configuration = "PRIVATE"
#   vpc_endpoint_ids       = ["vpce-039b151462ddf05f7"]
#   xray_tracing = true
#   tag-project_name = "goyoyaku"
#   # lambda_ses_email_arn = module.goyoyaku_ses_email_lambda.lambda_arn
#   # lambda_sns_message_arn = module.goyoyaku_sns_message_lambda.lambda_arn
#   json_file_path = data.template_file.private_api_spec.rendered
#   function_names = [module.goyoyaku_sns_message_lambda.function_name,module.goyoyaku_ses_email_lambda.function_name]
# }

# # This block is used to reference JSON file of API Gateway. (which consists of all configurations of API Gateway.)
#   data "template_file" "private_api_spec" {
#     template = file("${path.module}/API_GTW_JSON/apigtw_private_config.json")

#     #Lambda arn which will be used as trigger for api:
#     #These variables are used in JSON files, to avoid static arn value of lambda
#     # It is present in "uri" argument of "x-amazon-apigateway-integration" section.
#     vars = {
#       lambda_ses_email_arn = module.goyoyaku_ses_email_lambda.lambda_arn 
#       lambda_sns_message_arn = module.goyoyaku_sns_message_lambda.lambda_arn
#     }
#   }