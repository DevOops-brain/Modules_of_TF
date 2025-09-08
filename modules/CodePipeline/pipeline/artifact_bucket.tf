resource "aws_s3_bucket" "codepipeline_bucket" {
  count  = var.required_artifact_bucket ? 1 : 0
  bucket = "${lower(var.vendor)}-${lower(var.project_name)}-${lower(var.identifier)}-artifact-bucket"
}
