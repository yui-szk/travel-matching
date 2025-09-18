resource "aws_eip" "nat_a" {
  domain = "vpc"
  tags = {
    Name = "${local.product}-${var.env}-nat-a"
  }
}

resource "aws_eip" "nat_c" {
  count  = local.isProduction ? 1 : 0
  domain = "vpc"
  tags = {
    Name = "${local.product}-${var.env}-nat-c"
  }
}
