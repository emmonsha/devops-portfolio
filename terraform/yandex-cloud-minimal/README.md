# Terraform → Yandex Cloud (пример)

Минимальный пример IaC для облака, актуального в России: **Managed Kubernetes (MK8S) + VPC-сеть**.
Дополняет `gcp-microservices/` (готовый модуль Google) — здесь код написан мной.

⚠️ **Честно о статусе:** пример проверен через `terraform init` + `terraform validate` + `terraform plan`.
`terraform apply` **не выполнялся** — реальный кластер в Yandex Cloud не поднимался (нет платного аккаунта).
На собеседовании так и говори.

## Требования

- Terraform 1.6+
- Yandex Cloud: `cloud_id`, `folder_id`, сервисный аккаунт с ролью `editor`
- OAuth-токен или ключ сервисного аккаунта

## Проверка

```bash
cd terraform/yandex-cloud-minimal
cp terraform.tfvars.example terraform.tfvars   # заполнить cloud_id/folder_id
terraform init
terraform validate
terraform plan
```

## Что создаётся (при apply)

- VPC-сеть и подсеть;
- сервисный аккаунт для узлов;
- Managed Kubernetes кластер + группа узлов.
