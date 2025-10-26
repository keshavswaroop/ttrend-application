terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.18.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

module "ec2" {
    source = "./infra"
}