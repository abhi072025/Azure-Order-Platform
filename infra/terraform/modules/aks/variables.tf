variable "resource_group_name" {}
variable "location" {}
variable "vnet_id" {}
variable "subnet_id" {}
variable "acr_id" {}
variable "node_count" { default = 2 }
variable "node_vm_size" { default = "Standard_D2s_v3" }
