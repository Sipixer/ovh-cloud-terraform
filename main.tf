data "ovh_cloud_project_flavors" "flavors" {
  service_name = var.ovh_project_id
  region       = var.region
}

data "ovh_cloud_project_images" "images" {
  service_name = var.ovh_project_id
  region       = var.region
  os_type      = "linux"
}

locals {
  flavor_id = one([
    for f in data.ovh_cloud_project_flavors.flavors.flavors :
    f.id if f.name == var.flavor
  ])

  image_id = one([
    for i in data.ovh_cloud_project_images.images.images :
    i.id if i.name == var.image_name
  ])
}

resource "ovh_cloud_project_instance" "instance" {
  service_name   = var.ovh_project_id
  region         = var.region
  name           = "${var.prefix}-${terraform.workspace}-${var.instance_name}"
  billing_period = "hourly"

  flavor {
    flavor_id = local.flavor_id
  }

  boot_from {
    image_id = local.image_id
  }

  network {
    public = true
  }

  ssh_key_create {
    name       = "${var.prefix}-${terraform.workspace}-${var.instance_name}-key"
    public_key = var.ssh_public_key
  }
}
