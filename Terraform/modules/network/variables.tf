
variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of existing Resource Group"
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
