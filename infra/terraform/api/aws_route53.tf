resource "aws_route53_record" "alb_a" {
  zone_id = data.terraform_remote_state.base.outputs.aws_route53_zone_zone_id
  name    = "api.${local.product}.minguu42.dev"
  type    = "A"
  alias {
    evaluate_target_health = true
    name                   = aws_lb.api.dns_name
    zone_id                = aws_lb.api.zone_id
  }
}
