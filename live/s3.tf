# module "s3_bucket" {
#   source        = "../modules/S3"
#   bucket        = "terraform-bucket-demo-765" # bucket name
#   force_destroy = false
#   tags = {
#     Owner       = "vb"
#     Provisioner = "Terraform"
#   }
#   ############### Website Configurations ##############################################################
#   ## Below block needs to be added for creating s3 website. If you dont want to create website please remove this block 
#   website = {
#     index_document = "index.html"              ## home page of the website
#     error_document = "error.html"              ## error page for the website
#     routing_rules = [{                         ########################################################################
#       condition = {                            #                   Routing Rules for website                          #
#         key_prefix_equals = "docs/"            #                                                                      #
#       },                                       #                                                                      #
#       redirect = {                             #                                                                      #
#         replace_key_prefix_with = "documents/" ########################################################################
#       }
#       }, {
#       condition = {
#         http_error_code_returned_equals = 404
#         key_prefix_equals               = "archive/"
#       },
#       redirect = {
#         host_name          = "archive.myhost.com"
#         http_redirect_code = 301
#         protocol           = "https"
#         replace_key_with   = "not_found.html"
#       }
#     }]
#   }

#   #################### Encryption #################################################

#   # server_side_encryption_configuration = {
#   #   rule = {
#   #     apply_server_side_encryption_by_default = {
#   #       kms_master_key_id = aws_kms_key.objects.arn
#   #       sse_algorithm     = "aws:kms"
#   #     }
#   #   }
#   # }

#   ######################## versioning #####################################################
#   versioning = {
#     status     = true
#     mfa_delete = false
#   }
# }