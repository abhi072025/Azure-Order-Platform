resource "azurerm_servicebus_namespace" "sb" {
  name                = var.servicebus_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
}
resource "azurerm_servicebus_topic" "orders_topic" {
  name                = "orders-topic"
  namespace_name      = azurerm_servicebus_namespace.sb.name
  resource_group_name = var.resource_group_name
}
resource "azurerm_servicebus_subscription" "inventory_sub" {
  name                = "inventory-sub"
  namespace_name      = azurerm_servicebus_namespace.sb.name
  topic_name          = azurerm_servicebus_topic.orders_topic.name
  resource_group_name = var.resource_group_name
}
output "servicebus_namespace" { value = azurerm_servicebus_namespace.sb.name }
output "orders_topic_id" { value = azurerm_servicebus_topic.orders_topic.id }
