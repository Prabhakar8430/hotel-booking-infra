project     = "hotelbook"
environment = "prod"
aws_region  = "ap-south-1"

vpc_cidr             = "10.20.0.0/16"
public_subnet_cidrs  = ["10.20.1.0/24", "10.20.2.0/24"]
private_subnet_cidrs = ["10.20.11.0/24", "10.20.12.0/24"]

container_image = "nginx:latest"
container_port  = 80
task_cpu        = "1024"
task_memory     = "2048"
desired_count   = 2

db_instance_class = "db.t3.medium"
db_username       = "app_admin"
db_password       = "REPLACE_WITH_SECRETS_MANAGER_VALUE"
db_port           = 5432

backup_retention_period = 14
deletion_protection     = true