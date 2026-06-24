output "instance_id" {
  description = "Identifiant unique de l'instance OVHcloud"
  value       = ovh_cloud_project_instance.instance.id
}

output "instance_name" {
  description = "Nom de l'instance déployée"
  value       = ovh_cloud_project_instance.instance.name
}

output "instance_addresses" {
  description = "Adresses IP de l'instance"
  value       = ovh_cloud_project_instance.instance.addresses
}

output "region" {
  description = "Région OVHcloud"
  value       = var.region
}

output "flavor" {
  description = "Flavor utilisé (nom + UUID résolu)"
  value = {
    name = var.flavor
    id   = local.flavor_id
  }
}

output "image" {
  description = "Image utilisée (nom + UUID résolu)"
  value = {
    name = var.image_name
    id   = local.image_id
  }
}
