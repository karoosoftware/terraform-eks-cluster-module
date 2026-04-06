variable "cluster_name" {
  type = string
  description = "The name of the EKS cluster"
}

variable "cluster_role_name" {
  type        = string
  description = "Name of the IAM role used by the EKS control plane."
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs used by the EKS cluster and its attached compute."
}

variable "endpoint_private_access" {
  type        = bool
  description = "Whether the EKS cluster API endpoint is reachable from within the VPC."
}

variable "endpoint_public_access" {
  type        = bool
  description = "Whether the EKS cluster API endpoint is reachable from the public internet."
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "CIDR blocks allowed to reach the public EKS cluster API endpoint."
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for the EKS cluster."
}