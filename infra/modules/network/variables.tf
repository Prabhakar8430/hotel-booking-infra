variable "project" {
  type        = string
  description = "Project name, used in resource naming/tags"
}

variable "environment" {
  type        = string
  description = "Environment name (dev/prod)"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for public subnets (ALB)"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for private subnets (ECS + RDS)"
}

variable "container_port" {
  type        = number
  description = "Port the app container listens on"
  default     = 80
}

variable "db_port" {
  type        = number
  description = "Database port"
  default     = 5432
}