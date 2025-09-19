data "aws_key_pair" "bastion" {
  key_name = "${local.product}-${var.env}-bastion"
}

data "aws_ssm_parameter" "db_master_username" {
  name = "/${local.product}/${var.env}/db/master_username"
}

data "aws_ssm_parameter" "db_master_password" {
  name = "/${local.product}/${var.env}/db/master_password"
}
