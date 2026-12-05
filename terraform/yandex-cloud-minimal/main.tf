# VPC-сеть и подсеть
resource "yandex_vpc_network" "k8s" {
  name = "${var.cluster_name}-net"
}

resource "yandex_vpc_subnet" "k8s" {
  name           = "${var.cluster_name}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.k8s.id
  v4_cidr_blocks = ["10.10.0.0/24"]
}

# Сервисный аккаунт для узлов
resource "yandex_iam_service_account" "k8s_nodes" {
  name = "${var.cluster_name}-nodes"
}

resource "yandex_resourcemanager_folder_iam_member" "k8s_nodes_editor" {
  folder_id = var.folder_id
  role      = "editor"
  member    = "serviceAccount:${yandex_iam_service_account.k8s_nodes.id}"
}

# Managed Kubernetes кластер
resource "yandex_kubernetes_cluster" "k8s" {
  name       = var.cluster_name
  network_id = yandex_vpc_network.k8s.id

  master {
    version = "1.29"
    zonal {
      zone      = var.zone
      subnet_id = yandex_vpc_subnet.k8s.id
    }
    public_ip = true
  }

  service_account_id      = yandex_iam_service_account.k8s_nodes.id
  node_service_account_id = yandex_iam_service_account.k8s_nodes.id

  release_channel = "STABLE"
}

# Группа узлов
resource "yandex_kubernetes_node_group" "k8s" {
  cluster_id = yandex_kubernetes_cluster.k8s.id
  name       = "${var.cluster_name}-workers"
  version    = "1.29"

  instance_template {
    platform_id = "standard-v3"
    network_interface {
      nat        = true
      subnet_ids = [yandex_vpc_subnet.k8s.id]
    }
    resources {
      cores  = 2
      memory = 4
    }
    boot_disk {
      type = "network-hdd"
      size = 32
    }
  }

  scale_policy {
    fixed_scale {
      size = var.node_count
    }
  }
}
