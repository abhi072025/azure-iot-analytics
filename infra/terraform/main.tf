resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "iot_hub" {
  source = "./modules/iothub"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  iot_hub_name = var.iot_hub_name
}

module "eventhub" {
  source = "./modules/eventhub"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  eventhub_namespace = var.eventhub_namespace
}

module "cosmosdb" {
  source = "./modules/cosmosdb"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  cosmosdb_account = var.cosmosdb_account
}

module "storage" {
  source = "./modules/storage"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  storage_account = var.storage_account
}

module "containerapps" {
  source = "./modules/containerapps"
  resource_group_name = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  containerapps_env_name = var.containerapps_env_name
  api_service_name = var.api_service_name
  acr_name = var.acr_name
  function_app_name = var.function_app_name
}
