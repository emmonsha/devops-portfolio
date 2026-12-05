output "cluster_id" {
  description = "Managed Kubernetes cluster id"
  value       = yandex_kubernetes_cluster.k8s.id
}

output "cluster_endpoint" {
  description = "Kubernetes API endpoint"
  value       = yandex_kubernetes_cluster.k8s.master[0].public_ip
  sensitive   = true
}
