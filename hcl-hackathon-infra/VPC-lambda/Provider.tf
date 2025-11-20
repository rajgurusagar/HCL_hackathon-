terraform {
  backend "s3" {
    bucket = "hcl-hackathon-tfstate-bucket"
    key    = "api-gw-lambda/statefile"
    region = "ap-south-1"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.0.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "2.5.3"
    }
  }
}

provider "aws" {
  region = var.region
  # access_key = var.access_key
  # secret_key = var.secret_key
}
provider "local" {
}

