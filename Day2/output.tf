output "cloudfront_domain_name" {
  description = "CloudFront distribution domain"
  value       = aws_cloudfront_distribution.Hamada_CDN.domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.Hamada_CDN.id
}

output "application_url" {
  description = "HTTPS URL for the Cloudflare application hostname"
  value       = "https://${cloudflare_dns_record.web_server.name}"
}