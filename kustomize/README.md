# kustomize/my-kustomize — base + overlay

- `base/` — общие манифесты приложения: deployments, database (PostgreSQL PV/Service),
  networking (Ingress), certificates (cert-manager).
- `overlays/production/` — оверлей для продакшена: JSON-патчи (типы Service, NodePort,
  replicas), отдельные ConfigMap/Secrets и init-SQL.

Проверка:

```bash
kubectl kustomize kustomize/my-kustomize/base
kubectl kustomize kustomize/my-kustomize/overlays/production
```
