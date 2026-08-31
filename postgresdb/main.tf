locals {
#  ns_name = "postgres"
}

module "gke" {
  source = "./gke"

  project_id = var.project_id
  region     = var.region
}

module "postgres-deployment" {
  source = "./postgres-deployment"

  project_id = var.project_id
  region     = var.region
}