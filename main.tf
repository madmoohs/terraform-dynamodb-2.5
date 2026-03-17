provider "aws" {
  region = "ap-southeast-1"
}

terraform {
  backend "s3" {
    bucket = "muhsin-tfstate-bucket"
    key    = "terraform.tfstate"
    region = "ap-southeast-1"
  }
}

resource "aws_dynamodb_table" "bookinventory" {
  name         = "muhsin-bookinventory"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "ISBN"
  range_key = "Genre"

  attribute {
    name = "ISBN"
    type = "S"
  }

  attribute {
    name = "Genre"
    type = "S"
  }
}