# k8s-manifests/microservices — чистые Kubernetes-манифесты

Базовый способ развёртывания приложения без Helm/Kustomize: по одному манифесту на сервис
(booking, gateway, hotel, loyalty, payment, report, session), плюс `postgresql.yaml`,
`rabbitmq.yaml`, `configmap.yaml`, `secrets.yaml`.

Это самый простой вариант из трёх (манифесты → Kustomize → Helm) — точка входа, от которой
видно, зачем нужны более управляемые подходы.

Проверка (нужен любой кластер):

```bash
kubectl apply --dry-run=server -f k8s-manifests/microservices/
```
