# ansible — IaC установки кластера

`k3s_install.yml` — плейбук, который ставит K3s, GitLab Runner и локальный Docker registry.
Это Infrastructure as Code: окружение поднимается воспроизводимо, без ручных шагов.

Проверка синтаксиса:

```bash
ansible-playbook --syntax-check -i hosts.ini k3s_install.yml
```
