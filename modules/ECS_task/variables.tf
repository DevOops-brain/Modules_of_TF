variable "project_name" {
  type    = string
  default = ""
}

variable "name" {
  type    = string
  default = ""
}

variable "container_name" {
  type    = string
  default = ""
}

variable "Environment" {
  type    = string
  default = ""
}
variable "region" {
  type = string
}

variable "service_name" {
  type = string
}

variable "container_name" {
  type = string
  default = ""
}

variable "container_name_2" {
  type = string
  default = ""
}


#-------------------- Task variables ---------------------

variable "network_mode" {
  type    = string
  default = "awsvpc"
}

variable "requires_compatibilities" {
  type    = string
  default = "FARGATE"
}

variable "cpu" {
  type    = number
  default = 512
}

variable "memory" {
  type    = number
  default = 1024
}

variable "policy_arn" {
  type = any
}

variable "container_environment" {
  description = "Environment variables as string"
  type        = list(any)
  default     = []
}

variable "container_secrets" {
  description = "values from secrets manager"
  type        = list(any)
  default     = []
}

variable "container_port" {
  type    = number
  default = 80
}

# variable "protocol" {
#   type    = string
#   default = "tcp"
# }

# variable "container_name" {
#   type    = string
#   default = "test"
# }

variable "container_image" {
  type = string
}

variable "tags"{
   type = map(string)
   default = {
    Purpose = "ECS task purpose"
   }
 }

# variable "rds_secret_arn" {
#   type = string
# }

# variable "s3_arn" {
#   type = string
# }

# variable "mq_secret_arn" {
#   type = string
# }
