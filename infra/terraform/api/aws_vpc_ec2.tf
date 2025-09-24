resource "aws_security_group" "alb_api" {
  name   = "${local.product}-${var.env}-alb-api"
  vpc_id = data.terraform_remote_state.base.outputs.aws_vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "alb_api_http" {
  security_group_id = aws_security_group.alb_api.id
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "alb_api_https" {
  security_group_id = aws_security_group.alb_api.id
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "alb_api_egress" {
  security_group_id = aws_security_group.alb_api.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}
