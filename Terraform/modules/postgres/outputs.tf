
output "postgres_server_name" {
  value = azurerm_postgresql_flexible_server.postgres.name
}

output "postgres_fqdn" {
  value = azurerm_postgresql_flexible_server.postgres.fqdn
}

output "postgres_database_name" {
  value = azurerm_postgresql_flexible_server_database.todo_db.name
}

# output "postgres_subnet_id" {
#   value = azurerm_subnet.network.id
# }
