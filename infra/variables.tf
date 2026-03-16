variable "cluster_name" {
  description = "Nome do Cluster EKS"
  type        = string
  default     = "oficina-techchallenge"
}

variable "aws_region" {
  default = "us-east-1"
}