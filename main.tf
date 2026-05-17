provider "azurerm"{
    features {}
}
resource "azurerm_resource_group" "rg" {
    name = "my_resource_group"
    location = "East US"
}

resource "azurerm_storage_account" "storage" {
  name = "ryanwhytestorageaccct"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  account_tier = "Standard"
account_replication_type = "LRS"
}
resource "azurerm_virtual_machine" "vm" {
 name = "myVM"
 resource_group_name = azurerm_resource_group.rg.name
 location = azurerm_resource_group.rg.locationsize
 vm_size = "Standard_DS1_v2"
storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
  computer_name = "myVM"
  admin_password = "password"
   admin_username = "azureuser"

}
network_interface_ids =[azurerm_network_interface.nic.id]

}

