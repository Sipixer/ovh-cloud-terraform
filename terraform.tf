terraform {
  required_version = "~> 1.15"

  cloud {
    organization = "Sipixer"

    workspaces {
      tags    = ["cloud-programmation"]
      project = "OVH"
    }
  }

  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "~> 2.15.0"
    }
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.4.0"
    }

  }
}
