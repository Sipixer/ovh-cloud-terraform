variable "ovh_application_key" {
  type        = string
  description = "OVH API application key"
  sensitive   = true
}

variable "ovh_application_secret" {
  type        = string
  description = "OVH API application secret"
  sensitive   = true
}

variable "ovh_consumer_key" {
  type        = string
  description = "OVH API consumer key"
  sensitive   = true
}

variable "ovh_project_id" {
  type        = string
  description = "Service Name du projet OVHcloud Public Cloud"
}

variable "region" {
  type        = string
  description = "Région OVHcloud cible"
  default     = "GRA11"
}

variable "prefix" {
  type        = string
  description = "Préfixe (prénom) ajouté au nom des ressources"
  default     = "sylvain"
}

variable "instance_name" {
  type        = string
  description = "Nom de l'instance à créer"
  default     = "tp-1"
}

variable "flavor" {
  type        = string
  description = "Taille de l'instance (flavor OVHcloud)"
  default     = "d2-2"
}

variable "image_name" {
  type        = string
  description = "Nom de l'image système à déployer"
  default     = "Ubuntu 24.04"
}

variable "ssh_public_key" {
  type        = string
  description = "Clé SSH publique à injecter dans l'instance"
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDScIVf/y71/O6LFGKjJRTZ4zcPFjq8qd/yl1rzTi0l/ sylvain.rougie@ynov.com"
}
