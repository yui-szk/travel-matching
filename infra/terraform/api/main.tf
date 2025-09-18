terraform {
  required_version = ">= 1.0.0, < 2.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = "ap-northeast-1"
  default_tags {
    tags = {
      Product   = local.product
      Env       = var.env
      Owner     = "furukawa"
      ManagedBy = "terraform"
    }
  }
}

variable "api_image_tag" {
  type = string
  validation {
    condition     = length(var.api_image_tag) == 40
    error_message = "The api image tag is a 40-character string"
  }
}

variable "env" {
  type = string
  validation {
    condition     = contains(["prod", "stg"], var.env)
    error_message = "Only the following environment is allowed: prod | stg"
  }
}

locals {
  product      = "intern-202509"
  isProduction = var.env == "prod"
}

data "terraform_remote_state" "base" {
  backend = "s3"
  config = {
    bucket = local.isProduction ? "intern-202509-prod-tf-remote-state" : "intern-202509-stg-tf-remote-state"
    key    = "terraform.tfstate"
    region = "ap-northeast-1"
  }
}
