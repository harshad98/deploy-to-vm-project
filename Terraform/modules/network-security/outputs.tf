
output "appgw_nsg_id" {
  value = azurerm_network_security_group.appgw_nsg.id
}

output "app_nsg_id" {
  value = azurerm_network_security_group.app_nsg.id
}

output "db_nsg_id" {
  value = azurerm_network_security_group.db_nsg.id
}
