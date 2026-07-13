# Troubleshooting — Azure Fundamentos

## Login y suscripción

| Problema | Solución |
|----------|----------|
| `az login` bloqueado | `az login --use-device-code` |
| Suscripción incorrecta | `az account set --subscription <id>` |
| Sin permisos Contributor | Solicita rol en RG o suscripción |

## Nombres y cuotas

| Problema | Solución |
|----------|----------|
| Storage name invalid | 3–24 chars, solo minúsculas y números |
| VM quota 0 | Otra región o soporte Azure |
| Key Vault name taken | Cambia `LAB_SUFFIX` |

## Coste

| Problema | Solución |
|----------|----------|
| Factura inesperada | `az vm deallocate`, `./scripts/azure-cleanup.sh` |
| RG no borra | Quita locks M02-02 |

## Comandos

```bash
./scripts/azure-preflight.sh
./scripts/azure-cleanup.sh
az group show --name "$(source scripts/lab-vars.sh && echo $LAB_RG)"
```
