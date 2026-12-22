variable "s3_bucket" {
  description = "S3 bucket name"
  type        = string
  default     = "nti-terraform-day-2-hamada"
}


variable "kms_key_alias" {
  description = "KMS key alias"
  type        = string
  default     = "alias/Hamada_key"
}

variable "cloudflare_zone_id" {
  description = "Cloudflare zone ID for the application hostname"
  type        = string
  default     = "f068393926e8dee94aa05c72a2f3bc7a"
}

variable "app_hostname" {
  description = "Fully qualified application hostname in Cloudflare"
  type        = string
  default     = "hamada.omartamer.site"
}


