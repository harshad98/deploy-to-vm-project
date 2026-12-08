
                        #private dns zone
resource "azurerm_private_dns_zone" "postgres" {
  name                = "todo.internal.postgres.database.azure.com"
  resource_group_name = var.resource_group_name
}
                      #connect private dns with vnet
resource "azurerm_private_dns_zone_virtual_network_link" "postgres" {
  name                  = "postgres-vnet-link"
  # resource_group_name   = var.resource_group_name
  # private_dns_zone_name = azurerm_private_dns_zone.postgres.name
  private_dns_zone_id   = azurerm_private_dns_zone.postgres.id
  virtual_network_id    = var.vnet_id
  registration_enabled = false
}

                      #create postgresql server

resource "azurerm_postgresql_flexible_server" "postgres" {
  name                = var.postgres_server_name
  resource_group_name = var.resource_group_name
  location            = var.location

  version = "16"

  delegated_subnet_id = var.delegated_subnet_id
  private_dns_zone_id = azurerm_private_dns_zone.postgres.id

  public_network_access_enabled = false

  administrator_login    = var.postgres_admin_username
  administrator_password = var.postgres_admin_password

  sku_name   = "GP_Standard_D2s_v3"
  storage_mb = 32768

  backup_retention_days = 7

  depends_on = [
    azurerm_private_dns_zone_virtual_network_link.postgres
  ]

  tags = {
    environment = "dev"
    project     = "todo-microservices"
  }
}
              
                    #create database inside that server

resource "azurerm_postgresql_flexible_server_database" "todo_db" {
  name      = "todo_microservices_db"
  server_id = azurerm_postgresql_flexible_server.postgres.id

  charset   = "UTF8"
  collation = "en_US.utf8"
}

