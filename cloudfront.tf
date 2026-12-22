resource "aws_cloudfront_distribution" "Hamada_CDN" {
  origin {
    domain_name              = aws_s3_bucket.Day_2_S3.bucket_regional_domain_name
    origin_id                = "Hamada-S3-Origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.Hamada_OAC.id
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "Hamada Static Website CDN"
  aliases             = [var.app_hostname]
  default_root_object = "index.html"
  web_acl_id          = aws_wafv2_web_acl.Hamada_Waf.arn

  default_cache_behavior {
    target_origin_id = "Hamada-S3-Origin"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    viewer_protocol_policy = "redirect-to-https"

    cache_policy_id = data.aws_cloudfront_cache_policy.caching_optimized.id
  }

  price_class = "PriceClass_100"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate_validation.cloudfront.certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
}

resource "aws_cloudfront_origin_access_control" "Hamada_OAC" {
  name                              = "Hamada-S3-OAC"
  description                       = "CloudFront access to the private Hamada S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

