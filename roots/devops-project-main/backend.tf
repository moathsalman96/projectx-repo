terraform {
  required_version = ">= 1.6.6"

  backend "s3" {
    bucket         = "123456789012-terraform-state-dev"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "123456789012-terraform-lock-dev"
  }
}