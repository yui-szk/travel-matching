resource "aws_ecs_cluster" "main" {
  name = "${local.product}-${var.env}"
}
