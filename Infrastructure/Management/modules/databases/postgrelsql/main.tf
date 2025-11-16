resource "azurerm_postgresql_flexible_server" "this" {
  name                   = var.server_name
  resource_group_name    = var.resource_group_name
  location               = var.resource_group_location
  version                = var.server_version
  administrator_login    = var.admin_login
  administrator_password = var.admin_password
  storage_mb             = var.storage_mb
  sku_name               = var.sku
}


resource "azurerm_postgresql_flexible_server_database" "this"{
  name      = var.database_name
  server_id = azurerm_postgresql_flexible_server.this.id

  # prevent the possibility of accidental data loss'
  lifecycle {
    prevent_destroy = false
  }
}
