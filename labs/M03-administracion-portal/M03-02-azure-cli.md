# M03-02 — Azure CLI

[← Página anterior](M03-01-cloud-shell.md) · [Siguiente página →](../M04-computacion-azure/README.md)

### Objetivo

Usar Azure CLI desde Codespace/terminal: login, contexto, consultas y formato de salida.

### 1 — Preflight local

**Acción:** `./scripts/azure-preflight.sh`
**Resultado esperado:** OK.

### 2 — Consultas ARM

**Acción:**

```bash
source scripts/lab-vars.sh
az resource list --resource-group "$LAB_RG" --output table
az provider list --query "[?namespace=='Microsoft.Compute'].namespace" -o tsv
```

**Por qué:** `az resource list` vacío es normal hasta M04; el provider confirma acceso API.
**Resultado esperado:** Lista vacía o recursos existentes; provider `Microsoft.Compute`.

### 3 — Resource Explorer

**Acción:** Portal → **Resource Explorer** (o preview) → expande `subscriptions` → `resourceGroups` → tu RG.
**Por qué:** Vista JSON/ARM cruda de recursos.
**Resultado esperado:** Nodo RG visible.

## Reto

Exporta la definición del RG:

```bash
az group show --name "$LAB_RG" -o json | head -20
```
