terraform {
  backend "s3" {
    bucket         = "tf-remote-backend-hajarat"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tf-locks-hajarat"
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "dummy" {
  bucket = "tf-dummy-hajarat"
}
