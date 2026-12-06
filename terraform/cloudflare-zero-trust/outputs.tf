output "tunnel_id" {
  description = "Cloudflare Zero Trust Tunnel ID"
  value       = cloudflare_zero_trust_tunnel_cloudflared.homelab.id
}

output "tunnel_cname" {
  description = "Tunnel CNAME target"
  value       = "${cloudflare_zero_trust_tunnel_cloudflared.homelab.id}.cfargotunnel.com"
}

output "published_urls" {
  description = "Public HTTPS hostnames routed through the tunnel"
  value       = [for sub in keys(var.exposed_services) : "https://${sub}.${var.domain}"]
}
