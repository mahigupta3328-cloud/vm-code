resource "azurerm_resource_group" "mahirg" {
  name     = "mahirg67"
  location = "central india"
}

resource "azurerm_virtual_network" "mahi-net" {
  name                = "mahi-net321"
  address_space       = ["10.0.0.0/16"]
  resource_group_name = "mahirg67"
  location            = "central india"
}

resource "azurerm_subnet" "mahisub" {
  name                 = "mahisub34"
  resource_group_name  = "mahirg67"
  virtual_network_name = "mahi-net321"
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_network_interface" "mahinic" {
  name                = "mahinic"
  resource_group_name = "mahirg67"
  location            = "central india"

  ip_configuration {
    name                  = "internal"
    subnet_id             = azurerm_subnet.mahisub.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id   = azurerm_public_ip.mahipip.id
  }
}

resource "azurerm_public_ip" "mahipip" {
  name                = "mahipip"
   resource_group_name = "mahirg67"
  location = "central india"
  allocation_method       = "Static"
}

resource "azurerm_linux_virtual_machine" "mahi-vmac" {
  name                            = "mahi-vmac"
  resource_group_name             = "mahirg67"
  location                        = "central india"
  size                            = "Standard_D2s_v3"
  admin_username                  = "username"
  disable_password_authentication = "false"
  admin_password                   = "subhi@345"
  network_interface_ids   = [azurerm_network_interface.mahinic.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-1ts"
    version   = "latest"
  }
}
