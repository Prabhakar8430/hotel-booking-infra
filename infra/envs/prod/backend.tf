terraform {
  backend "s3" {
    bucket         = "hotelbook-terraform-state-prod"
    key            = "prod/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "hotelbook-terraform-locks-prod"
    encrypt        = true
  }
}