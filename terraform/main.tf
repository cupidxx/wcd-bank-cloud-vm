terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "wcd" {
  name     = "rg-wcd-contractor-poc"
  location = var.location
}

resource "azurerm_virtual_network" "wcd" {
  name                = "vnet-wcd-poc"
  address_space       = ["10.20.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.wcd.name
}

resource "azurerm_subnet" "contractor" {
  name                 = "snet-contractor"
  resource_group_name  = azurerm_resource_group.wcd.name
  virtual_network_name = azurerm_virtual_network.wcd.name
  address_prefixes     = ["10.20.1.0/24"]
}

resource "azurerm_network_security_group" "contractor" {
  name                = "nsg-wcd-contractor"
  location            = var.location
  resource_group_name = azurerm_resource_group.wcd.name
}

resource "azurerm_network_interface" "contractor" {
  name                = "nic-wcd-contractor"
  location            = var.location
  resource_group_name = azurerm_resource_group.wcd.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.contractor.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface_security_group_association" "contractor" {
  network_interface_id      = azurerm_network_interface.contractor.id
  network_security_group_id = azurerm_network_security_group.contractor.id
}

resource "azurerm_windows_virtual_machine" "contractor" {
  name                = "wcd-contractor-vm"
  computer_name       = "wcdcontractor"
  resource_group_name = azurerm_resource_group.wcd.name
  location            = var.location
  size                = "Standard_B2s"
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.contractor.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}
