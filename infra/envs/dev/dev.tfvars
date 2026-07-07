project     = "hotelbook"
environment = "dev"
aws_region  = "ap-south-1"

vpc_cidr             = "10.10.0.0/16"
public_subnet_cidrs  = ["10.10.1.0/24", "10.10.2.0/24"]
private_subnet_cidrs = ["10.10.11.0/24", "10.10.12.0/24"]

container_image = "nginx:latest"
container_port  = 80
task_cpu        = "256"
task_memory     = "512"
desired_count   = 1

db_instance_class = "db.t3.micro"
db_username       = "app_admin"
db_password       = "dev-local-password-change-me"
db_port           = 5432

backup_retention_period = 1
deletion_protection     = false