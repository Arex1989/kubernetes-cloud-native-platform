variable "location" {
  description = "Azure region for Project 4 infrastructure"
  type        = string
  default     = "uksouth"
}

variable "resource_group_name" {
  description = "Dedicated resource group for Project 4 AKS"
  type        = string
  default     = "rg-project4-aks-dev"
}

variable "cluster_name" {
  description = "AKS development cluster name"
  type        = string
  default     = "aks-project4-dev"
}

variable "node_vm_size" {
  description = "AKS system node virtual machine size"
  type        = string
  default     = "Standard_D4s_v6"
}

variable "node_count" {
  description = "Number of AKS system nodes"
  type        = number
  default     = 2
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 3 && floor(var.node_count) == var.node_count
    error_message = "Node count must be a whole number between 1 and 3."
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}


variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "authorized_ip_ranges" {
  description = "Authorized AKS API server CIDR ranges"
  type        = list(string)
  validation {
    condition     = length(var.authorized_ip_ranges) > 0 && alltrue([for cidr in var.authorized_ip_ranges : can(cidrhost(cidr, 0)) && endswith(cidr, "/32")])
    error_message = "Provide at least one authorized IPv4 /32 CIDR range."
  }
}
