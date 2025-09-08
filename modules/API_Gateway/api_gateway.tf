# Steps to create api gateway module:

# 1. First of all, you have to manually create API Gateway, which you want to build through terraform, to obtain the configuration file in json format.
# 2. Note: All the configurations should be in detail.. which you require.
# 3. Thereafter, executing the below command, will provide you the json file which will contain all the specs/config which were in the manual api gateway.
#    (Resources/methods/integration request/integration response)

# Execute the below command: 

# aws apigateway get-export --parameters extensions='apigateway' --rest-api-id ii5senmf58 --stage-name dev --export-type oas30 api1.json 

# ii5senmf58 --> id of the api
# api1.json  --> file in which the json is to be stored
# dev --> stage name

# Note when you will create two different types of API GTW i.e PRIVATE AND REGIONAL , there will be two different JSON files, 
# but for in this case, I will reference to only one .. for example purpose.

# Hence, in the data block of live folder, you need to provide reference to two different JSON files. but in this case it will
# be referenced to only one.
  


resource "aws_api_gateway_rest_api" "this" {
    body = var.json_file_path

  name = "${lower(var.maintainer)}-${lower(var.project_name)}-${lower(var.Environment)}-${var.service_name}-api"

  endpoint_configuration {
    types = [var.endpoint_configuration]
    vpc_endpoint_ids = var.vpc_endpoint_ids # This argument will be used in case of private api gateway only
  }
}


