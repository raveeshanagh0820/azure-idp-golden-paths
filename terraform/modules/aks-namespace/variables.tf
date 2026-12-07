variable "namespace_name" {
  type        = string
  description = "Target AKS namespace name"
}

variable "team_name" {
  type        = string
  description = "Owning application team"
}

variable "environment" {
  type        = string
  default     = "prod"
}

variable "entra_group_object_id" {
  type        = string
  description = "Microsoft Entra ID group object ID for namespace RBAC"
}

variable "cpu_request_limit" {
  type    = string
  default = "4"
}

variable "memory_request_limit" {
  type    = string
  default = "8Gi"
}

variable "cpu_hard_limit" {
  type    = string
  default = "8"
}

variable "memory_hard_limit" {
  type    = string
  default = "16Gi"
}

variable "max_pods" {
  type    = string
  default = "30"
}
