resource "aws_api_gateway_domain_name" "example" {
  certificate_arn = aws_acm_certificate_validation.example.certificate_arn # this referenced certificate is dummy.. You can create it through terraform OR import through data.
  domain_name     = var.domain_name  
}