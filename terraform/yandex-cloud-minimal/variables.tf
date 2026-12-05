variable "cloud_id" {
  description = "Yandex Cloud cloud id"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud folder id"
  type        = string
}

variable "cluster_name" {
  description = "Managed Kubernetes cluster name"
  type        = string
  default     = "demo-k8s"
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 2
}
