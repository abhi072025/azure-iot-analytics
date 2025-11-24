output "iot_hub_hostname" {
  value = module.iot_hub.iot_hub_hostname
}

output "eventhub_connection_string" {
  value = module.eventhub.eventhub_connection_string
}

output "cosmosdb_endpoint" {
  value = module.cosmosdb.cosmosdb_endpoint
}

output "storage_account_name" {
  value = module.storage.storage_account_name
}

output "containerapps_env_id" {
  value = module.containerapps.containerapps_env_id
}
