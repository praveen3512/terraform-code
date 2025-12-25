variable "rg" {
  type = map(object({
    name     = string
    location = string
  }))

}

variable "vnet2" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = optional(list(string))
    dns_servers         = optional(list(string))

    subnets = optional(map(object({
      name             = string
      address_prefixes = list(string)
    })))
  }))
}

variable "nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}
variable "security_rules" {
  type = map(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = optional(string)
    destination_port_range     = optional(string)
    source_address_prefix      = optional(string)
    destination_address_prefix = optional(string)
  }))
  default = {}
}
variable "stg" {
  type = map(object({
    resource_group_name  = string
    location             = string
    storage_account_name = string
    account_tier         = string
    replication_type     = string
    tags                 = map(string)
  }))
}