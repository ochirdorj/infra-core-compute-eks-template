# EKS VARIABLES

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version"
  default     = "1.31"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for EKS cluster and node groups"
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "CIDR blocks that can access the EKS public API endpoint"
  default     = ["0.0.0.0/0"]
}

variable "instance_types" {
  type        = list(string)
  description = "EC2 instance types for node group"
  default     = ["t3.medium"]
}

variable "capacity_type" {
  type        = string
  description = "ON_DEMAND or SPOT"
  default     = "ON_DEMAND"
}

variable "desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}

variable "max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 3
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to all resources"
  default     = {}
}

variable "sso_admin_role_arn" {
  type        = string
  description = "ARN of the SSO admin IAM role to grant EKS cluster admin access"
}