variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare Account ID (pass via TF_VAR_cloudflare_account_id)"
}

variable "cloudflare_zone_id" {
  type        = string
  description = "Cloudflare DNS Zone ID"
}

variable "domain" {
  type        = string
  default     = "lab.example.com"
  description = "Base domain managed in Cloudflare"
}

variable "tunnel_name" {
  type    = string
  default = "homelab-zero-trust"
}

variable "allowed_admin_emails" {
  type        = list(string)
  default     = ["admin@example.com"]
  description = "Emails permitted by Cloudflare Zero Trust Access policy"
}

variable "exposed_services" {
  type = map(object({
    origin_url          = string
    require_access_auth = bool
  }))
  description = "Map of subdomain -> internal origin URL and Access protection flag"
}
