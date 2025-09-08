data "aws_region" "current" {}

## lookup information about the current AWS region in which terraform is working.
data "aws_caller_identity" "current" {}

## lookup current information about the current AWS partition in which terraform is working.  
data "aws_partition" "current" {}
## arn:${data.aws_partition.current.partition}:s3:::my-bucket"
