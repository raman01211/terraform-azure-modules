output "vault_id" {
  description = "The resource ID of the Key Vault"
  value       = azurerm_key_vault.this.id
}

output "vault_uri" {
  description = "The URI of the Key Vault"
  value       = azurerm_key_vault.this.vault_uri
}

output "secret_ids" {
  description = "Map of secret names to their versions"
  value       = { for k, v in azurerm_key_vault_secret.this : k => v.id }
}

output "key_ids" {
  description = "Map of key names to their IDs"
  value       = { for k, v in azurerm_key_vault_key.this : k => v.id }
}

output "certificate_ids" {
  description = "Map of certificate names to their IDs"
  value       = { for k, v in azurerm_key_vault_certificate.this : k => v.id }
}

output "private_endpoint_id" {
  description = "The ID of the private endpoint (if created)"
  value       = var.private_endpoint_enabled ? azurerm_private_endpoint.this[0].id : null
}
