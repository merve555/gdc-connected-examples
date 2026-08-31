terraform {
  required_providers {
    google = {
      source                = "hashicorp/google"
      version               = "5.8.0"
      configuration_aliases = [google.staging] #declaring a configuration alias to use an alternative provider, specifically for pointing to staging APIs.
    }
  }
}

provider "google" {
  project                       = var.fleet_project
  alias                         = "prod-1"
  edgecontainer_custom_endpoint = "https://edgecontainer.googleapis.com/v1/"
  gkehub_feature_custom_endpoint = "https://gkehub.googleapis.com/v1/"
}

provider "google" {
  project = var.fleet_project
}