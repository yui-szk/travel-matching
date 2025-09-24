resource "aws_s3_bucket" "web" {
  bucket = "${local.product}-${var.env}-web"

  tags = {
    Name = "${local.product}-${var.env}-web"
  }
}

data "aws_iam_policy_document" "web" {
  version = "2012-10-17"
  # policy_id = "PolicyForCloudFrontPrivateContent"

  statement {
    # sid    = "AllowCloudFrontServicePrincipal"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.web.arn}/*"]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.web.arn]
    }
  }
}

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
  bucket = aws_s3_bucket.web.bucket
  policy = data.aws_iam_policy_document.web.json
}
