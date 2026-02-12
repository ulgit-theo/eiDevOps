resource "azurerm_network_interface" "nic" {
  name                = "nic-${var.vm_name}"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vm_name
  resource_group_name = var.rg_name
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = "adminuser"
  network_interface_ids = [azurerm_network_interface.nic.id]

  admin_ssh_key {
    username   = "adminuser"
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCuoM2GRFz60/NMSS97WsRYXgURmihH2tCDxYIMMwJ6QFJ94Y1CLJMsXDxjlDcK0dBluVd+dsG1JocWYeSwG0WYQJqR+0yuWgocRnwkxnQNJiW4iaGt3t/mw1kJXVfIDJnbHyYkxVm3jatkucpMrbn6FngAEfyPNwe6WCcLAS8KVQdexqfatS4WFumOGN3l5jdjsynzFt7NNrdRrT1Am2MRbTRfgGLN8o38FkUKVlm6Kfk4UVSRcncxRkVMHM+JOo6tjvNys4ysh//puZhPZ98NGz1revkgcDX/nftuiHn+fpvgx+5CIOb5DY9tP6gjUzReUuP/18+oIVHlkeweylJuB8I8gE3CtI2DHeselQRPB9DLj9zMKIF9npqNK9PBTqUPj2a3CVugoF9efMRfcBCU/epFxtYDlwJP2RwSz/L2dqjOObbm9gotj5XmPxUPg6eV2vJzWcScOTadTlicy8qB1qnd/nQmJb+4nXOhdORoCxyxyi06c9sMl+GHITsv1tJfYyqKmjt8zXMum4yo/W00K5cZE2SC+oLALqvbOorjYJ/4g15PK21Q5zQ4zVlrcm46EO/0+rayhlG9qDIEWkSLLbZXOFEQy1o0mEROEhGp04JMh/489HPHNFcFE1uaMTffQBoXLa8/Dm5lihadUvbKxwUawj2J+y7AJFFjre1+nQ== kuatetheo2.0@gmail.com"

  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }
}