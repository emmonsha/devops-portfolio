# DevOps Portfolio — Kubernetes · Helm · CI/CD · IaC

[![validate](https://github.com/emmonsha/devops-portfolio/actions/workflows/validate.yml/badge.svg)](https://github.com/emmonsha/devops-portfolio/actions/workflows/validate.yml)

**EN:** Hands-on DevOps artifacts — Kubernetes manifests, a custom Helm chart, Kustomize overlays,
GitLab CI/CD, Ansible, Terraform and Istio, built around a ready-made microservices demo app.
Open to remote / international teams.

**Автор:** Павел Игнатьев · [github.com/emmonsha](https://github.com/emmonsha)

---

## Что сделано мной

Микросервисное приложение — это **готовый учебный проект** [Google Online Boutique
(`microservices-demo`)](https://github.com/GoogleCloudPlatform/microservices-demo); его код я не писал.
**Моя работа — вся инфраструктурная обвязка вокруг него.** Чтобы не было иллюзий на собеседовании,
вот что именно сделано здесь:

- **Helm-чарт** `helm/my-helm-app` — написан с нуля: 20+ шаблонов (Deployments, Services, HPA, PVC,
  Ingress, HTTPRoute, Secrets/ConfigMap, ServiceAccount, `NOTES.txt`, тест-хук `helm test`).
- **Kustomize** `kustomize/my-kustomize` — base + overlay `production` с патчами (replicas, resources,
  cert-manager Certificate).
- **Kubernetes-манифесты** `k8s-manifests/microservices` — развёртывание 8 сервисов + PostgreSQL.
- **Ansible** `ansible/k3s_install.yml` — плейбук установки K3s + GitLab Runner + registry.
- **GitLab CI/CD** `ci-cd/` — модульный пайплайн `prepare → build → test → staging` (GitLab CI, Kaniko).
- **K3s-кластер** `k3s-cluster/` — скрипты сборки кластера, БД, networking, TLS через cert-manager
  (ClusterIssuer, wildcard Certificate), Prometheus Operator.
- **Istio** `istio/` — Gateway, VirtualService (маршрутизация), egress-политики.
- **Terraform** `terraform/gcp-microservices` — **готовый модуль Google** (не мой код); я его
  адаптировал под запуск, проверял через `terraform init/validate/plan`. **`apply` не выполнял** —
  реальный кластер в GCP не поднимал.

## Стек

| Навык | Уровень | Где подтверждается |
|---|---|---|
| Kubernetes | уверенно | `k8s-manifests/`, `helm/`, `k3s-cluster/` |
| Helm | уверенно | `helm/my-helm-app` (20+ шаблонов) |
| Kustomize | уверенно | `kustomize/my-kustomize` |
| K3s | уверенно | `k3s-cluster/` |
| Docker / Kaniko | уверенно | `ci-cd/gitlab/ci/build.yml` |
| GitLab CI/CD | уверенно | `ci-cd/` (4 стадии) |
| Ansible | средний | `ansible/k3s_install.yml` |
| Istio | базовый | `istio/` |
| cert-manager | средний | `k3s-cluster/certificates/` |
| Prometheus / Grafana | базовый | `k3s-cluster/prometheus-operator/` |
| Terraform | базовый (только `validate`/`plan`) | `terraform/gcp-microservices/` |
| Linux / Bash | уверенно | `monitoring/linux-monitoring/` |

## Что внутри

| Каталог | Что демонстрирует | Стек |
|---|---|---|
| [`helm/`](helm/) | Собственный Helm-чарт: 20+ шаблонов, HPA, PVC, ingress, secrets/configmap, helpers | Helm 3, Kubernetes |
| [`kustomize/`](kustomize/) | Kustomize base + overlays (production): патчи, overlays, управление конфигурацией | Kustomize |
| [`k8s-manifests/`](k8s-manifests/) | Чистые Kubernetes-манифесты микросервисного приложения (8 сервисов + PostgreSQL) | Kubernetes |
| [`k3s-cluster/`](k3s-cluster/) | Сборка кластера K3s: база, БД, networking, TLS-сертификаты, Prometheus Operator, скрипты деплоя | K3s, cert-manager, Prometheus |
| [`ansible/`](ansible/) | Playbook установки K3s + GitLab Runner + registry (IaC) | Ansible |
| [`ci-cd/`](ci-cd/) | Модульный GitLab CI/CD: prepare → build → test → staging, раннеры в Kubernetes | GitLab CI, Kaniko, Docker |
| [`terraform/`](terraform/) | IaC для GCP: кластер, Memorystore (Redis), сети | Terraform |
| [`istio/`](istio/) | Service mesh: gateway, маршрутизация, egress-политики | Istio |
| [`monitoring/`](monitoring/) | **Только Bash-скрипты** мониторинга Linux: логгеры, отчёты, разбор логов | Bash |

> Prometheus/Grafana живут не в `monitoring/`, а в `k3s-cluster/prometheus-operator` —
> это манифесты установки оператора, а не мои дашборды.

## Архитектура приложения

Микросервисное приложение (booking/hotel/payment/loyalty/session/report/gateway) + PostgreSQL и RabbitMQ —
это [Google Online Boutique](https://github.com/GoogleCloudPlatform/microservices-demo).
Разворачивается тремя способами: чистые манифесты → Kustomize → Helm (от простого к управляемому).

```
gateway ─┬─ booking ─── hotel
         ├─ payment
         ├─ loyalty
         ├─ session
         └─ report
                    ↘ PostgreSQL (per-service DB) + RabbitMQ
```

## Требования

Перед запуском убедись, что установлено:

| Инструмент | Версия | Проверка |
|---|---|---|
| Kubernetes | 1.28+ (любой кластер: K3s, kind, GKE) | `kubectl version` |
| Helm | 3.12+ | `helm version` |
| kubectl | 1.28+ | `kubectl version --client` |
| Kustomize | встроен в kubectl (`kubectl kustomize`) или 5.x | `kustomize version` |
| Ansible | 2.15+ (для `ansible/`) | `ansible --version` |
| Terraform | 1.6+ (для `terraform/`) | `terraform version` |

**Образы:** приложение использует образы из
[`GoogleCloudPlatform/microservices-demo`](https://github.com/GoogleCloudPlatform/microservices-demo)
(`gcr.io/google-samples/microservices-demo/*`). Свой registry не требуется.

## Быстрый старт (Helm)

```bash
# 1. Проверка чарта
helm lint helm/my-helm-app
helm template my-app helm/my-helm-app

# 2. Установка (значения секретов задаются через --set или values-файл)
helm install my-app helm/my-helm-app \
  --set postgresql.password="<secret>" \
  --set rabbitmq.password="<secret>" \
  --set authKey="<secret>"

# 3. Проверка
kubectl get pods -w
helm test my-app
```

> ⚠️ Все пароли/токены вынесены в `values.yaml` (плейсхолдер `CHANGE_ME`) или Secrets.
> Реальных секретов в репозитории нет.

## Проверка работоспособности

```bash
helm lint helm/my-helm-app && helm template my-app helm/my-helm-app   # Helm
kubectl kustomize kustomize/my-kustomize                              # Kustomize
terraform -chdir=terraform/gcp-microservices validate                 # Terraform
bash -n monitoring/linux-monitoring/09/emmonsha_exporter.sh           # Bash
```

Всё это же автоматически гоняется в CI: GitHub Actions workflow
[`validate.yml`](.github/workflows/validate.yml).

## Лицензия

MIT. Приложение — [Google Online Boutique](https://github.com/GoogleCloudPlatform/microservices-demo)
(Apache-2.0); инфраструктурная обвязка — моя.
