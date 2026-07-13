# M07-02 — Key Vault

[← Página anterior](M07-01-rbac.md) · [Siguiente página →](../M08-supervision-costes/README.md)

### Objetivo

Crear Key Vault y almacenar un secreto de ejemplo (no secretos reales).

**Acción:**

```bash
source scripts/lab-vars.sh
KV="${LAB_PREFIX}-kv"
az keyvault create --name "$KV" --resource-group "$LAB_RG" --location "$AZURE_LOCATION"
az keyvault secret set --vault-name "$KV" --name lab-demo --value "demo-only-not-production"
az keyvault secret show --vault-name "$KV" --name lab-demo --query value -o tsv
```

**Resultado esperado:** Secreto recuperable (solo en lab; borra con cleanup).
