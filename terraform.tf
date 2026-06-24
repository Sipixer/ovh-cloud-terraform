terraform {
  required_version = "~> 1.15"

  cloud {
    organization = "Sipixer"

    workspaces {
      name = "cloud-programmation"
    }
  }

  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "~> 2.0"
    }
  }
}
