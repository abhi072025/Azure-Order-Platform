resource "random_pet" "server_id" {}
resource "azurerm_sql_server" "sql" {
  name                         = "sql-orderplatform-${random_pet.server_id.id}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_username
  administrator_login_password = var.sql_admin_password
}
resource "azurerm_sql_database" "orders" {
  name                = "ordersdb"
  resource_group_name = var.resource_group_name
  location            = var.location
  server_name         = azurerm_sql_server.sql.name
  sku_name            = "GP_Gen5_2"
}
output "sql_server_fqdn" { value = azurerm_sql_server.sql.fully_qualified_domain_name }
