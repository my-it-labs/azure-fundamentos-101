# M06-01 — Storage Account

[← Página anterior](README.md) · [Siguiente página →](M06-02-blob-upload.md)

### Objetivo

Crear Storage Account con redundancia LRS para el lab.

**Acción:**

```bash
source scripts/lab-vars.sh
SA="$LAB_SA_NAME"
az storage account create \
  --resource-group "$LAB_RG" \
  --name "$SA" \
  --location "$AZURE_LOCATION" \
  --sku Standard_LRS \
  --kind StorageV2 \
  --output table
```

> Ajusta `SA` si el nombre global no es único (quita guiones del prefix).

**Resultado esperado:** Storage account `Succeeded`.
