module "rg" {
  source = "../module/rg"
  rg     = var.rg

}
module "stg" {
  depends_on = [module.rg]
  source     = "../module/stg"
  stg        = var.stg
}

module "vnet" {
  source = "../module/vnet"
  vnet2  = var.vnet2
}

module "nsg" {
  source = "../module/nsg"
  nsgs   = var.nsgs
}

# module "security_rules" {
#   source = "../module/security_rules"

#   resource_group_name = azurerm_resource_group.rg.name
#   nsg_name            = azurerm_network_security_group.nsg.name
#   security_rules      = var.security_rules
# }