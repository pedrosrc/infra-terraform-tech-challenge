output "cluster_endpoint" {
  description = "Endpoint para API do Kubernetes"
  value       = aws_eks_cluster.eks_cluster.endpoint
}

output "cluster_name" {
  description = "Nome do Cluster Kubernetes"
  value       = aws_eks_cluster.eks_cluster.name
}