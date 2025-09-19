data "terraform_remote_state" "base" {
  backend = "s3"
  config = {
    bucket = local.isProduction ? "intern-202509-prod-tf-remote-state" : "intern-202509-stg-tf-remote-state"
    key    = "terraform.tfstate"
    region = "ap-northeast-1"
  }
}

data "aws_ssm_parameter" "api_host" {
  name = "/${local.product}/${var.env}/api/host"
}

data "aws_ssm_parameter" "api_port" {
  name = "/${local.product}/${var.env}/api/port"
}

data "aws_ssm_parameter" "db_host" {
  name = "/${local.product}/${var.env}/db/host"
}

data "aws_ssm_parameter" "db_master_username" {
  name = "/${local.product}/${var.env}/db/master_username"
}

data "aws_ssm_parameter" "db_master_password" {
  name = "/${local.product}/${var.env}/db/master_password"
}
