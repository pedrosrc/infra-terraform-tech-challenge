variable "cluster_name" {
  description = "Nome do Cluster EKS"
  type        = string
  default     = "soat-k8s-cluster"
}

variable "aws_region" {
  default = "us-east-1"
}