# k3s-cluster — сборка кластера K3s

Артефакты для развёртывания и настройки кластера K3s:

- `base/` — базовые манифесты;
- `database/` — БД в кластере;
- `networking/` — сетевые настройки;
- `certificates/` — TLS через cert-manager: `ca-issuer.yaml`, `cluster-issuer.yaml`,
  `certificate.yaml`, `wildcard-certificate.yaml`;
- `prometheus-operator/` — манифесты установки Prometheus Operator;
- `services/` — сервисы;
- `deploy-scripts/` — скрипты деплоя;
- `Vagrantfile` — виртуальные машины для локального кластера.

```bash
kubectl apply --dry-run=server -f k3s-cluster/certificates/
```
