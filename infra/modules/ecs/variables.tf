variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "alb_sg_id" {
  type = string
}

variable "ecs_sg_id" {
  type = string
}

variable "container_image" {
  type        = string
  description = "e.g. nginx:latest or a placeholder backend image"
  default     = "nginx:latest"
}

variable "container_port" {
  type    = number
  default = 80
}

variable "task_cpu" {
  type        = string
  description = "dev=256, prod=512/1024"
}

variable "task_memory" {
  type        = string
  description = "dev=512, prod=1024/2048"
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "log_retention_days" {
  type    = number
  default = 7
}

variable "db_endpoint" {
  type    = string
  default = ""
}

variable "db_port" {
  type    = number
  default = 5432
}