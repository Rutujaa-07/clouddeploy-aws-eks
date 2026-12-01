output "eks_cluster_name" {
  description = "EKS Cluster Name"
  value       = aws_eks_cluster.clouddeploy.name
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster Endpoint"
  value       = aws_eks_cluster.clouddeploy.endpoint
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.clouddeploy_vpc.id
}