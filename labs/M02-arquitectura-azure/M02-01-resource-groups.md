# M02-01 — Resource Groups

[← Página anterior](README.md) · [Siguiente página →](M02-02-tags-locks.md)

### Objetivo

Crear el resource group principal del curso con ARM/Bicep y validarlo en portal y CLI.

### 1 — Despliegue Bicep

**Acción:**

```bash
source scripts/lab-vars.sh
az deployment sub create \
  --location "$AZURE_LOCATION" \
  --template-file infra/bicep/resource-group.bicep \
  --parameters location="$AZURE_LOCATION" labPrefix="$LAB_PREFIX"
```

**Por qué:** Introduce IaC antes de crear recursos sueltos en portal.
**Resultado esperado:** RG `${LAB_PREFIX}-rg` en la región elegida.

### 2 — Verificar

**Acción:**

```bash
az group show --name "$LAB_RG" --output table
```

**Por qué:** Confirma permisos y nombre antes de M04+.
**Resultado esperado:** `ProvisioningState: Succeeded`.

### 3 — Portal

**Acción:** Resource groups → abre `LAB_RG` → pestaña **Overview** y **Tags**.
**Por qué:** Refuerza vista dual CLI/portal.
**Resultado esperado:** RG vacío listo para recursos.

## Comprueba tu entendimiento

¿Por qué un RG no implica aislamiento de red?
→ El RG es contenedor lógico; la red la define la VNet (M05).
