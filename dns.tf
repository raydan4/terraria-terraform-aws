locals {
  sanitized_world_name = trim(
    regexreplace(lower(var.terraria_config_world_name), "[^a-z0-9]+", "-"]),
    "-"
  )
}

resource "cloudflare_dns_record" "terraria_dns" {
  zone_id = var.cloudflare_zone_id
  name = "${local.sanitized_world_name}.terraria"
  content = aws_instance.terraria_server.public_ip
  type = "A"
  ttl  = 60s
  proxied = false
}
