resource "aws_acm_certificate" "primary" {
  domain_name       = "*.${local.product}.minguu42.dev"
  validation_method = "DNS"
}

resource "aws_acm_certificate_validation" "primary" {
  certificate_arn         = aws_acm_certificate.primary.arn
  validation_record_fqdns = [for record in aws_route53_record.certificate : record.fqdn]
}
