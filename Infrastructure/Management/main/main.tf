provider "azurerm" {
  features {}

  subscription_id = "cba98166-e4c5-4425-9df3-3db44a13dcc5"
}

module "postgresql" {
  source = "../modules/databases/postgrelsql"

  resource_group_location = var.location
  resource_group_name     = var.resource_group_name

  server_name    = var.server_name
  server_version = var.postgresql_server_version
  storage_mb     = var.postgresql_server_storage_mb
  database_name  = var.postgresql_database_name
  admin_login    = var.admin_login
  admin_password = var.admin_password
}

module "resource_group" {
  source = "../modules/resource_groups"

  location = var.location
  name     = var.resource_group_name
}