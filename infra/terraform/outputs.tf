output "acr_login_server" { value = module.acr.acr_login_server }
output "aks_kube_config" { value = module.aks.kube_config_raw }
output "sql_fqdn" { value = module.azuresql.sql_server_fqdn }
output "servicebus_namespace" { value = module.servicebus.servicebus_namespace }
