# helm/my-helm-app — собственный Helm-чарт

Написан с нуля: 20+ шаблонов для развёртывания микросервисного приложения
(booking, hotel, payment, loyalty, session, report, gateway + PostgreSQL + RabbitMQ).

Что внутри:
- `deployment-*.yaml` — Deployments для каждого сервиса;
- `service-*.yaml` — Services;
- `configmap.yaml`, `configmap-init-sql.yaml` — конфигурация и init-SQL;
- `secret-*.yaml` — Secrets (плейсхолдеры `CHANGE_ME`, реальных секретов нет);
- `hpa.yaml`, `pvc-postgresql.yaml`, `ingress.yaml`, `httproute.yaml`;
- `serviceaccount.yaml`, `NOTES.txt`, `tests/test-connection.yaml` (для `helm test`).

Проверка:

```bash
helm lint helm/my-helm-app
helm template my-app helm/my-helm-app | head -40
```
