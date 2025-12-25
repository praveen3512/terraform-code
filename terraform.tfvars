rg = {
  r1 = {
    name     = "pra"
    location = "centralindia"
  }

  r2 = {
    name     = "pra2"
    location = "central india"
  }
}
stg = {
  sa1 = {
    storage_account_name = "hae"
    resource_group_name  = "pra"
    location             = "central india"
    replication_type     = "LRS"
    account_tier         = "Standard"

    tags = {
      env = "dev"
    }
  }
}


vnet2 = {
  vnet1 = {
    name                = "nav1"
    location            = "central india"
    resource_group_name = "pra1"
    address_space       = ["10.1.0.0/16"]
    dns_servers         = ["10.1.0.0", "10.1.0.5"]
    subnets = {
      s1 = {
        name             = "sub1"
        address_prefixes = ["10.1.1.0/24"]
      }
      s2 = {
        name             = "sub2"
        address_prefixes = ["10.1.2.0/24"]
      }
    }
  }
}

nsgs = {
  n1 = {
    name                = "nsg"
    location            = "central india"
    resource_group_name = "pra1"
  }

  # security_rules = {
  #   rule1 = {
  #     name                       = "sshrule1"
  #     priority                   = 100
  #     direction                  = "Inbound"
  #     access                     = "Allow"
  #     protocol                   = "Tcp"
  #     source_port_range          = "*"
  #     destination_port_range     = "*"
  #     source_address_prefix      = "*"
  #     destination_address_prefix = "*"
  #   }
  #   rule2 = {
  #     name                       = "sshrule2"
  #     priority                   = 100
  #     direction                  = "Inbound"
  #     access                     = "Allow"
  #     protocol                   = "Tcp"
  #     source_port_range          = "*"
  #     destination_port_range     = "*"
  #     source_address_prefix      = "*"
  #     destination_address_prefix = "*"
  #   }
  #   }
}
