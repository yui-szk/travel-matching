resource "aws_lb" "api" {
  name               = "${local.product}-${var.env}-api-public"
  internal           = false
  load_balancer_type = "application"
  subnets            = [data.terraform_remote_state.base.outputs.aws_subnet_public_a_id, data.terraform_remote_state.base.outputs.aws_subnet_public_c_id]
  security_groups    = [aws_security_group.alb_api.id]
}

resource "aws_lb_listener" "api_http" {
  load_balancer_arn = aws_lb.api.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "404 Not Found"
      status_code  = 404
    }
  }
}

resource "aws_lb_listener_rule" "api" {
  listener_arn = aws_lb_listener.api_http.arn
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.api.arn
  }
  condition {
    path_pattern {
      values = ["*"]
    }
  }
}

resource "aws_lb_target_group" "api" {
  name        = "${local.product}-${var.env}-api-public"
  port        = 8080
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = data.terraform_remote_state.base.outputs.aws_vpc_id
  health_check {
    path = "/health"
  }
}
