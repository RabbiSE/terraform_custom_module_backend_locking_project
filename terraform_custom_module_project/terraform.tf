terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.42.0"
    }
  }

  backend "s3" {
    bucket = "dev-s3-state-bucket-remote-01"
    key = "terraform.tfstate"
    region = "eu-north-1"
    dynamodb_table = "dev-dynamodb-state-table"
  }

  #backend "s3" {
  #  bucket = "prod-s3-state-bucket-remote-01"
  #  key = "terraform.tfstate"
  #  region = "eu-north-1"
  #  dynamodb_table = "prod-dynamodb-state-table"
  #}
}