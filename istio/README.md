# istio — service mesh

- `frontend-gateway.yaml` — Istio Gateway для входящего трафика;
- `frontend.yaml` — VirtualService (маршрутизация);
- `allow-egress-googleapis.yaml` — ServiceEntry/egress-политика для внешних Google API.

Проверка:

```bash
kubectl apply --dry-run=server -f istio/
```
