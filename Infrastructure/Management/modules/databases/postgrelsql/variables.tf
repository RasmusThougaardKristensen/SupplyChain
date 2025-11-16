variable "resource_group_location" {
  type        = string
  description = "Location for the Azure resources."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "server_name" {
  type        = string
  description = "Server name for the database to be placed "
}

variable "server_version" {
  description = "The version of the server"
  type        = string
  default = "16"
}

variable "database_name" {
  description = "Name of the database"
  type = string
}

variable "storage_mb" {
  description = "The max storage allowed"
  type        = number
  default = 32768 # 32GB which is the minimum
}

variable "admin_login" {
  description = "PostgreSQL administrator login"
  type        = string
  sensitive   = true
}

variable "admin_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}

variable "sku" {
  description = "The SKU of PostgreSQL Server"
  type = string
  default = "B_Standard_B1ms"
}