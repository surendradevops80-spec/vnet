resource "azurerm_resource_group" "sky" {
  for_each = var.sky1.rg
  name     = each.key
  location = each.value
}
resource "azurerm_storage_account" "sk_st" {
  depends_on               = [azurerm_resource_group.sky]
  for_each                 = var.sky_storage
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_replication_type = "LRS"
  account_tier             = "Standard"
}

resource "azurerm_network_security_group" "skysecurity" {
  name                = "sk-security-group"
  location            = azurerm_resource_group.sky["rg1"].location
  resource_group_name = azurerm_resource_group.sky["rg1"].name
}

resource "azurerm_virtual_network" "example" {
  name                = "sk-network"
  location            = azurerm_resource_group.sky["rg1"].location
  resource_group_name = azurerm_resource_group.sky["rg1"].name

  address_space = ["10.0.0.0/16"]

  dns_servers = ["10.0.0.4", "10.0.0.5"]

  subnet {
    name             = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
  }

  subnet {
    name             = "subnet2"
    address_prefixes = ["10.0.2.0/24"]
    security_group   = azurerm_network_security_group.skysecurity.id
  }

  tags = {
    environment = "Production"
  }
}