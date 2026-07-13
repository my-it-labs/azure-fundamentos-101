# Infraestructura — plantillas y referencias

Plantillas **Bicep** reutilizables en labs. Despliegue desde suscripción o RG según indique cada módulo.

## Bicep

| Archivo | Uso |
|---------|-----|
| `bicep/resource-group.bicep` | RG con tags del curso (M02) |

## Despliegue ejemplo (M02)

```bash
source scripts/lab-vars.sh
az deployment sub create \
  --location "$AZURE_LOCATION" \
  --template-file infra/bicep/resource-group.bicep \
  --parameters location="$AZURE_LOCATION" labPrefix="$LAB_PREFIX"
```

## Convención

- Prefijo: `LAB_PREFIX` de `scripts/lab-vars.sh`
- Un resource group principal: `LAB_RG`
- Limpieza: `scripts/azure-cleanup.sh`
