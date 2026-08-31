data "google_project" "project" {
  project_id = var.fleet_project
}

resource "google_project_service" "project" {

  for_each           = toset(var.enable_apis)
  service            = each.key
  disable_on_destroy = false

}

resource "google_edgecontainer_cluster" "default" {
  provider = google.staging
  name     = var.cluster_name
  location = var.location

  authorization {
    admin_users {
      username = var.admin_user
    }
  }

  networking {
    cluster_ipv4_cidr_blocks  = ["${var.cluster_ipv4_cidr_blocks}"]
    services_ipv4_cidr_blocks = ["${var.services_ipv4_cidr_blocks}"]
  }

  fleet {
    project = "projects/${data.google_project.project.number}"
  }

  external_load_balancer_ipv4_address_pools = [var.external_load_balancer_ipv4_address_pools]

  control_plane {
    local {
      node_location            = var.node_location
      node_count               = var.node_count
      shared_deployment_policy = "ALLOWED"
    }
  }

  labels = {
    team = "gdc_solutions"
  }
}
