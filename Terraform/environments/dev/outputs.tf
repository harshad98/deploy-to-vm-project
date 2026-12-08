output "resource_group_name" {
  value = module.resource_group.resource_group_name
}

output "resource_group_id" {
  value = module.resource_group.resource_group_id
}

// network
output "vnet_id" {
  value = module.network.vnet_id
}

output "vnet_name" {
  value = module.network.vnet_name
}

output "appgw_subnet_id" {
  value = module.network.appgw_subnet_id
}

output "app_subnet_id" {
  value = module.network.app_subnet_id
}

output "db_subnet_id" {
  value = module.network.db_subnet_id
}

        #postgres
# output "postgres_server_name" {
#   value= module.postgres.postgres_server_name
# }

# output "postgres_fqdn" {
#   value = module.postgres.postgres_fqdn
# }

# output "postgres_database_name" {
#   value = azurerm_postgresql_flexible_server_database.todo_db.name
# }
          #VM
output "vm_name" {
  value = module.vm.vm_name
}

output "vm_private_ip" {
  value = module.vm.private_ip_address
}

output "vm_id" {
  value = module.vm.vm_id
}