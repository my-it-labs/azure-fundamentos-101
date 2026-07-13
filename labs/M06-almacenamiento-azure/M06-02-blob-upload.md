# M06-02 — Blob upload

[← Página anterior](M06-01-storage-account.md) · [Siguiente página →](../M07-identidad-seguridad/README.md)

### Objetivo

Crear contenedor blob y subir un archivo de prueba.

**Acción:**

```bash
source scripts/lab-vars.sh
SA="$LAB_SA_NAME"
az storage container create --account-name "$SA" --name lab --auth-mode login
echo "azure lab" > /tmp/lab.txt
az storage blob upload --account-name "$SA" --container-name lab \
  --name lab.txt --file /tmp/lab.txt --auth-mode login
az storage blob list --account-name "$SA" --container-name lab --auth-mode login -o table
```

**Resultado esperado:** Blob `lab.txt` listado.

## Reto

Genera un **SAS** de lectura con expiración 1 h (documentación `az storage blob generate-sas`).
