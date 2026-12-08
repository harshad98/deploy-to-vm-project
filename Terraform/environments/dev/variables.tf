# resource group
variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

                   # network vnet and Subnets


variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
                 # application gateway subnet
variable "appgw_subnet_name" {
  description = "application gateway subnet name"
  type= string
}

variable "appgw_subnet_address_prefix" {
  description = "CIDR range for Application Gateway subnet"
  type        = list(string)
}

                 #application subnet
variable "app_subnet_name" {
  description = "app subnet name"
  type= string
}

variable "app_subnet_address_prefix" {
  description = "CIDR range for Application subnet"
  type        = list(string)
}

               # database subnet
variable "db_subnet_name" {
  description = "db subnet name"
  type= string
}

variable "db_subnet_address_prefix" {
  description = "CIDR range for Database subnet"
  type        = list(string)
}

                 #network security group

variable "appgw_subnet_cidr" {
  description = "Application Gateway subnet CIDR"
  type        = string
}

variable "app_subnet_cidr" {
  description = "Application subnet CIDR"
  type        = string
}

variable "admin_source_cidr" {
  description = "Trusted administrator public IP in CIDR notation"
  type        = string
}

                  #database
variable "postgres_server_name" {
  type = string
}

variable "postgres_admin_username" {
  type = string
}

variable "postgres_admin_password" {
  type      = string
  sensitive = true
}
          #VM

variable "vm_name" {
  type = string
}

variable "vm_size" {
  type    = string
  default = "Standard_D2s_v5"
}


variable "admin_username" {
  type = string
}

variable "ssh_public_key_path" {
  type = string
}