variable "name" {
  description = "Name of ECR"
  type    = string
  default = "test-ecr"
}

variable "scan_on_push" {
  description = "(Required) Indicates whether images are scanned after being pushed to the repository"
  type    = any
  default = false
}

variable "image_tag_mutability" {
  description = "Must be one of: MUTABLE or IMMUTABLE."
  type    = string
  default = "MUTABLE"
}

variable "tags" {
  description = "(Optional) A mapping of tags to assign to the ECR."
  type        = map(string)
  default     = {
    Owner       = "vb"
    Provisioner = "Terraform"
  }
}