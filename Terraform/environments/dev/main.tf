module "resource_group" {
  source = "../../modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location

  tags = {
    environment = "dev"
    project     = "todo-app"
    managed_by  = "terraform"
  }
}

module "network" {
  source = "../../modules/network"
  vnet_name           = var.vnet_name
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name

  address_space = var.address_space

  tags = {
    Environment = "dev"
    Project     = "todo-app"
  }
  # Subnet names
  appgw_subnet_name = var.appgw_subnet_name
  app_subnet_name   = var.app_subnet_name
  db_subnet_name    = var.db_subnet_name

  # Subnet CIDRs
  appgw_subnet_address_prefix = var.appgw_subnet_address_prefix
  app_subnet_address_prefix   = var.app_subnet_address_prefix
  db_subnet_address_prefix    = var.db_subnet_address_prefix
}

                             #network security
module "network_security" {
  source = "../../modules/network-security"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  # Subnet IDs from Network module
  appgw_subnet_id = module.network.appgw_subnet_id
  app_subnet_id   = module.network.app_subnet_id
  db_subnet_id    = module.network.db_subnet_id

  # Subnet CIDR ranges
  appgw_subnet_cidr = var.appgw_subnet_cidr
  app_subnet_cidr   = var.app_subnet_cidr

  # Replace with your trusted public IP
  admin_source_cidr = var.admin_source_cidr
}

                        #postgres
module "postgres" {
  source = "../../modules/postgres"
  resource_group_name = module.resource_group.resource_group_name
  vnet_id    = module.network.vnet_id
  delegated_subnet_id = module.network.db_subnet_id
  vnet_name = var.vnet_name
  postgres_server_name= var.postgres_server_name
  location            = var.location
  postgres_admin_username = var.postgres_admin_username
  postgres_admin_password=var.postgres_admin_password
}

          #VM
module "vm" {
  source= "../../modules/vm"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vm_name = var.vm_name
  vm_size = var.vm_size

  subnet_id = module.network.app_subnet_id

  admin_username = var.admin_username

  ssh_public_key_path = file(pathexpand(var.ssh_public_key_path))
  }
