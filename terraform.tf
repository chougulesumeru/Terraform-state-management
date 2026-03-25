# configure terrafor.tf file

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.6"
    }
  }


  backend "s3" {
    bucket         = "state-s3-bkt"
    key            = "terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-lock-state"
    encrypt = true
  }
}
