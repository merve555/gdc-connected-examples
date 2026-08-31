variable "environment" {
  description = "Heading all the terraform.tfvars files"
}
variable "enable_apis" {
  description = "List of all apis required for GDCE"
}

variable "location" {
  description = "(Required) The location of the resource."
}

variable "fleet_project" {
  description = "(Required) The name of the Fleet host project where this cluster will be registered. Project names are formatted as projects/<project-number>."
}

variable "cluster_name" {
  description = "(Required) The GDCE cluster name."
  type        = string
}

variable "admin_user" {
  description = "admin_users - (Required) User that will be granted the cluster-admin role on the cluster, providing full access to the cluster. Currently, this is a singular field, but will be expanded to allow multiple admins in the future. Structure is documented below."
  type        = string
}

variable "cluster_ipv4_cidr_blocks" {
  description = "(Required) All pods in the cluster are assigned an RFC1918 IPv4 address from these blocks. Only a single block is supported. This field cannot be changed after creation."
  type        = string
  default     = null
}
variable "services_ipv4_cidr_blocks" {
  description = "(Required) All services in the cluster are assigned an RFC1918 IPv4 address from these blocks. Only a single block is supported. This field cannot be changed after creation."
  type        = string
  default     = null
}

variable "nodepool_name" {
  description = "(Required) The resource name of the node pool."
  type        = string
  default     = null

}

variable "node_location" {
  description = "(Required) Name of the Google Distributed Cloud Edge zone where this node pool will be created. For example: us-central1-edge-customer-a."
  type        = string
}

variable "node_count" {
  description = "(Required) The number of nodes in the pool."
  type        = number
}

variable "external_load_balancer_ipv4_address_pools" {
  description = ""
  type        = string
}
