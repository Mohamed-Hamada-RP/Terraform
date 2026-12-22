resource "cloudflare_dns_record" "web_server" {
  zone_id = var.cloudflare_zone_id
  name    = var.app_hostname
  content = aws_cloudfront_distribution.Hamada_CDN.domain_name
  type    = "CNAME"
  ttl     = 1
  proxied = true
}