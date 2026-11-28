output "resource_group_name" {
  value = azurerm_resource_group.wcd.name
}

output "virtual_machine_name" {
  value = azurerm_windows_virtual_machine.contractor.name
}

output "private_ip_address" {
  value = azurerm_network_interface.contractor.private_ip_address
}
