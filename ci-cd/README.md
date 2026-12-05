# ci-cd — модульный GitLab CI/CD

Пайплайн из четырёх стадий: `prepare → build → test → staging`.
Конфигурация разбита на модули (`ci-cd/gitlab/ci/`): `templates.yml`, `prepare.yml`, `build.yml`,
`test.yml`, `staging.yml`. Сборка образов — Kaniko (без Docker-демона), раннеры работают в Kubernetes.

Проверка (нужен gitlab-ci-lint или локальный GitLab):

```bash
# офлайн-проверка структуры
python3 -c "import yaml; yaml.safe_load(open('gitlab-ci.yml'))" && echo OK
```
