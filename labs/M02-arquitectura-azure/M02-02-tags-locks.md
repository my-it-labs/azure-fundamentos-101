# M02-02 — Tags y locks

[← Página anterior](M02-01-resource-groups.md) · [Siguiente página →](../M03-administracion-portal/README.md)

### Objetivo

Aplicar tags de coste/curso y un lock de solo lectura sobre el resource group.

### 1 — Tags adicionales

**Acción:**

```bash
source scripts/lab-vars.sh
az group update --name "$LAB_RG" \
  --set tags.course=azure-fundamentos-101 tags.owner="$LAB_SUFFIX" tags.env=lab
```

**Por qué:** Cost Management y Policy usan tags para informes.
**Resultado esperado:** Tags visibles en portal.

### 2 — Lock Read-only

**Acción:**

```bash
az lock create --name lab-readonly --lock-type ReadOnly --resource-group "$LAB_RG"
```

**Por qué:** Demuestra protección contra borrado/modificación accidental.
**Resultado esperado:** Al intentar borrar el RG, Azure bloquea la operación.

### 3 — Quitar lock (fin de práctica)

**Acción:**

```bash
az lock delete --name lab-readonly --resource-group "$LAB_RG"
```

**Por qué:** Los locks impiden cleanup; quítalos antes de `azure-cleanup.sh`.
**Resultado esperado:** Lock eliminado.

## Reto

Documenta una convención de nombres para VMs: `{LAB_PREFIX}-vm-{rol}`.
