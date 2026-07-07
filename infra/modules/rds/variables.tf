variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "rds_sg_id" {
  type = string
}

variable "engine_version" {
  type    = string
  default = "16.4"
}

variable "instance_class" {
  type        = string
  description = "e.g. db.t3.micro for dev, db.t3.medium+ for prod"
}

variable "allocated_storage" {
  type    = number
  default = 20
}

variable "db_name" {
  type    = string
  default = "hotel_bookings_db"
}

variable "db_username" {
  type      = string
  sensitive = true
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_port" {
  type    = number
  default = 5432
}

variable "backup_retention_period" {
  type        = number
  description = "Days to retain automated backups. dev=1, prod=7+"
}

variable "deletion_protection" {
  type        = bool
  description = "dev=false, prod=true"
}

variable "multi_az" {
  type    = bool
  default = false
}