output "server_id" {
  description = "The ID of the PostgreSQL Flexible Server"
  value       = azurerm_postgresql_flexible_server.this.id
}

output "server_name" {
  description = "The name of the PostgreSQL Flexible Server"
  value       = azurerm_postgresql_flexible_server.this.name
}

output "fqdn" {
  description = "The FQDN of the PostgreSQL Flexible Server"
  value       = azurerm_postgresql_flexible_server.this.fqdn
}

output "database_ids" {
  description = "Map of database names to their IDs"
  value       = { for k, v in azurerm_postgresql_flexible_server_database.this : k => v.id }
}

output "private_endpoint_id" {
  description = "The ID of the private endpoint (if created)"
  value       = var.private_access ? azurerm_private_endpoint.this[0].id : null
}

output "private_dns_zone_id" {
  description = "The ID of the private DNS zone (if created)"
  value       = var.private_access ? azurerm_private_dns_zone.this[0].id : null
}
