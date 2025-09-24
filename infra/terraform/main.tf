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

output "aws_vpc_id" {
  value = aws_vpc.main.id
}

output "aws_subnet_public_a_id" {
  value = aws_subnet.public_a.id
}

output "aws_subnet_public_c_id" {
  value = aws_subnet.public_c.id
}

output "aws_subnet_private_a_id" {
  value = aws_subnet.private_a.id
}

output "aws_subnet_private_c_id" {
  value = aws_subnet.private_c.id
}

output "aws_ecr_repository_api_repository_url" {
  value = aws_ecr_repository.api.repository_url
}

output "aws_ecs_cluster_id" {
  value = aws_ecs_cluster.main.id
}

output "aws_route53_zone_zone_id" {
  value = aws_route53_zone.primary.zone_id
}

output "aws_acm_certificate_primary_arn" {
  value = aws_acm_certificate.primary.arn
}
