variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "server_name" {
  description = "PostgreSQL server name"
  type        = string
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


variable "postgresql_server_version" {
  description = "The version of the PostgreSQL server"
  type        = number
  default     = 16
}

variable "postgresql_server_storage_mb" {
  description = "The max storage allowed for the PostgreSQL server"
  type        = number
  default     = 32768 # 32GB which is the minimum
}

variable "postgresql_database_name" {
  description = "The name of the postgresql database"
  type        = string
}