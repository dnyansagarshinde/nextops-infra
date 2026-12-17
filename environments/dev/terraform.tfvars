resource_groups = {
  dev = {
    name     = "rg-nextops-dev"
    location = "East US"
  }
}

virtual_networks = {
  dev = {
    vnet_name     = "vnet-nextops-dev"
    vnet_location = "East US"
    rg_name       = "rg-nextops-dev"
    address_space = ["10.20.0.0/16"]
  }
}

subnets = {
  dev = {
    subnet_name      = "snet-nextops-dev"
    rg_name          = "rg-nextops-dev"
    vnet_name        = "vnet-nextops-dev"
    address_prefixes = ["10.20.1.0/24"]
  }
}

linux_virtual_machines = {
  dev = {
    vm_name        = "vm-nextops-dev"
    nic_name       = "nic-nextops-dev"
    nsg_name       = "nsg-nextops-dev"
    location       = "East US"
    rg_name        = "rg-nextops-dev"
    vm_size        = "Standard_B1s"
    admin_username = "nextopsadmin"

    vnet_name   = "vnet-nextops-dev"
    subnet_name = "snet-nextops-dev"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts-gen2"
    image_version   = "latest"

    nsg_rules = [
      {
        name                       = "allow-ssh-from-my-ip"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "22"
        source_address_prefix      = "103.133.67.111/32"
        destination_address_prefix = "*"
      }
    ]
  }
}
