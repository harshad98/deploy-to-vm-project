
variable "resource_group_name" {
  description = "Azure Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "appgw_subnet_id" {
  description = "Application Gateway subnet ID"
  type        = string
}

variable "app_subnet_id" {
  description = "Application VM subnet ID"
  type        = string
}

variable "db_subnet_id" {
  description = "Database subnet ID"
  type        = string
}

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
