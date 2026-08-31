variable "project_id" {
  type        = string
  description = "GCP project ID"
  default = "114133601394"
}

variable "region" {
  type        = string
  description = "GCP region for the GKE Enterprise cluster"
  default = "europe-west3"
}
