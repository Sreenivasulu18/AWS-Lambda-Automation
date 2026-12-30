terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.19.0"
    }
    archive ={
      source = "hashicorp/archive"
      version = "~> 2.7"
    }
  }

  backend "s3" {
    bucket = "remote-state-96s-18"
    key    = "lambda-demo"
    region = "us-east-1"
    # dynamodb_table = "terraform_lock"
    use_lockfile = true
    encrypt = true
  }

}

provider "aws" {
    region = "us-east-1"
}
