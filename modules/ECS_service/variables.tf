#-------------------- Meta variables ---------------------#
variable "project_name" {
  type    = string
  default = ""
}

variable "Environment" {
  type    = string
  default = ""
}

variable "service_name" {
  type    = string
  default = ""
}

#-------------------- Task variables ---------------------#
# ECS Service
variable "cluster" {
  description = "The ECS cluster to create the service in."
  type        = string
}

variable "task_definition" {
  description = "Family:revision or full ARN of the task definition that you want to run in your service."
  type        = string
  default     = ""
}

variable "desired_count" {
  description = "Number of instances of the task definition."
  type        = number
  default     = 1
}

variable "deployment_minimum_healthy_percent" {
  description = "Lower limit (% of desiredCount) of the number of running tasks that must remain running and healthy"
  type        = number
  default     = 100
}

variable "deployment_maximum_percent" {
  description = "Upper limit (% of desiredCount) of the number of running tasks that can be running"
  type        = number
  default     = 200
}

variable "launch_type" {
  description = "Launch type on which to run your service. Valid values: EC2, FARGATE, EXTERNAL"
  type        = string
  default     = "FARGATE"
}

variable "scheduling_strategy" {
  description = "Scheduling strategy to use for the service. Valid values: REPLICA and DAEMON"
  type        = string
  default     = "REPLICA"
}

variable "platform_version" {
  description = "Platform version on which to run your service."
  type        = string
  default     = "LATEST"
}

variable "force_new_deployment" {
  description = "Enable to force a new task deployment of the service."
  type        = bool
  default     = false
}

## Network Configuration
variable "subnets" {
  type    = list(string)
  default = [""]
}

variable "assign_public_ip" {
  type    = bool
  default = false
}

## Autoscaling Target
variable "max_capacity" {
  type        = number
  description = "autoscaling maximum capacity"
  default     = null
}


variable "min_capacity" {
  type        = number
  description = "autoscaling maximum capacity"
  default     = null
}

variable "enable_execute_command" {
  type        = bool
  description = "Specifies whether to enable Amazon ECS Exec for the tasks within the service."
  default     = false
}

# Network and Security
variable "vpc_id" {
  type = string
}

variable "ingress" {
  description = "Ingress rules for the ECS security group."
  default     = [{}]
  type        = any
}

variable "egress" {
  description = "Egress rules for the ECS security group."
  default     = [{}]
  type        = any
}

variable "container_port" {
  description = "Port on the container to associate with the load balancer."
  type        = number
  default     = 80
}

variable "load_balancer_tg_arn" {
  description = "The ARN of the load balancer target group"
  type        = string
  default     = null
}

variable "prefix" {
  description = "for name."
  default     = ""
  type        = any
}