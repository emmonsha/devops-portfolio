# monitoring — Bash-скрипты мониторинга Linux

Здесь **только Bash** (никаких Prometheus/Grafana — те живут в `k3s-cluster/prometheus-operator`):

- `01/`–`07/` — учебные задачи: обработка аргументов, генерация данных, разбор логов;
- `06/` — GoAccess: анализ веб-логов, фильтры по статусам и ошибкам;
- `09/emmonsha_exporter.sh` — собственный exporter-скрипт, `start_service.sh` — запуск как сервис.

Проверка синтаксиса:

```bash
find . -name '*.sh' -print0 | xargs -0 -n1 bash -n && echo "all OK"
```
