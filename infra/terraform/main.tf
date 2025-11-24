resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}
module "vnet" {
  source = "./modules/vnet"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  vnet_cidr = var.vnet_cidr
}
module "acr" {
  source = "./modules/acr"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  acr_name = var.acr_name
}
module "azuresql" {
  source = "./modules/azuresql"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  sql_admin_username = var.sql_admin_username
  sql_admin_password = var.sql_admin_password
}
module "servicebus" {
  source = "./modules/servicebus"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  servicebus_name = var.servicebus_name
}
module "aks" {
  source = "./modules/aks"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  vnet_id = module.vnet.vnet_id
  subnet_id = module.vnet.aks_subnet_id
  acr_id = module.acr.acr_id
  node_count = var.aks_node_count
  node_vm_size = var.aks_node_vm_size
}

output "acr_login_server" { value = module.acr.acr_login_server }
output "aks_kube_config" { value = module.aks.kube_config_raw }
output "sql_fqdn" { value = module.azuresql.sql_server_fqdn }
output "servicebus_namespace" { value = module.servicebus.servicebus_namespace }
