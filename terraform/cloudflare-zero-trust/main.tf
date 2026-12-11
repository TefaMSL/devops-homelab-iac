terraform {
  required_version = ">= 1.6.0"
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.29"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "cloudflare" {
  # Reads CLOUDFLARE_API_TOKEN from environment variables automatically
}

resource "random_id" "tunnel_secret" {
  byte_length = 32
}

resource "cloudflare_zero_trust_tunnel_cloudflared" "homelab" {
  account_id = var.cloudflare_account_id
  name       = var.tunnel_name
  secret     = random_id.tunnel_secret.b64_std
  config_src = "cloudflare"
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "homelab" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.homelab.id

  config {
    dynamic "ingress_rule" {
      for_each = var.exposed_services
      content {
        hostname = "${ingress_rule.key}.${var.domain}"
        service  = ingress_rule.value.origin_url
      }
    }

    ingress_rule {
      service = "http_status:404"
    }
  }
}

resource "cloudflare_record" "service_cname" {
  for_each = var.exposed_services

  zone_id = var.cloudflare_zone_id
  name    = each.key
  type    = "CNAME"
  content = "${cloudflare_zero_trust_tunnel_cloudflared.homelab.id}.cfargotunnel.com"
  proxied = true
  ttl     = 1
  comment = "Managed by Terraform — Zero Trust Tunnel route"
}

resource "cloudflare_zero_trust_access_application" "admin_apps" {
  for_each = { for k, v in var.exposed_services : k => v if v.require_access_auth }

  zone_id                   = var.cloudflare_zone_id
  name                      = "${each.key} (Homelab)"
  domain                    = "${each.key}.${var.domain}"
  type                      = "self_hosted"
  session_duration          = "12h"
  auto_redirect_to_identity = false
}

resource "cloudflare_zero_trust_access_policy" "allow_admins" {
  for_each = cloudflare_zero_trust_access_application.admin_apps

  zone_id        = var.cloudflare_zone_id
  application_id = each.value.id
  name           = "Allow Authorized Admins"
  precedence     = 1
  decision       = "allow"

  include {
    email = var.allowed_admin_emails
  }
}
