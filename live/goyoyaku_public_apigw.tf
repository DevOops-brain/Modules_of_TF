# module "goyoyaku_public_apigw" {
#   source = "../modules/API_Gateway"
#   Environment  = "dev"
#   maintainer   = "vb"
#   project_name = "goyoyakumenu"
#   service_name = "public-api-gtw"
#   stage_name = "dev"
#   endpoint_configuration = "REGIONAL"
#   xray_tracing = true
#   json_file_path = data.template_file.public_api_spec.rendered
#   tag-project_name = "goyoyaku" #this argument is for tags
#   depends_on = [ module.goyoyaku_sitemap_lambda ]
#   function_names = [module.goyoyaku_sitemap_lambda.function_name, module.gochumon_product_detail_lambda.function_name]
# }

# # This block is used to reference JSON file of API Gateway. (which consists of all configurations of API Gateway.)
#   data "template_file" "public_api_spec" {
#     template = file("${path.module}/API_GTW_JSON/apigtw_public_config.json")

#     #Lambda arn which will be used as trigger for api:
#     #These variables are used in JSON files, to avoid static arn value of lambda
#     # It is present in "uri" argument of "x-amazon-apigateway-integration" section.
#     vars = {
#       lambda_sitemap_arn = module.goyoyaku_sitemap_lambda.lambda_arn
#       lambda_product_detail_arn = module.gochumon_product_detail_lambda.lambda_arn
#     }
#   }
