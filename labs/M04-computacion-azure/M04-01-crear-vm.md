# M04-01 — Crear VM

[← Página anterior](README.md) · [Siguiente página →](M04-02-acceso-ssh.md)

### Objetivo

Desplegar una VM Linux Ubuntu de tamaño mínimo en `LAB_RG`.

### 1 — Crear VM

**Acción:**

```bash
source scripts/lab-vars.sh
VM_NAME="${LAB_PREFIX}-vm01"
az vm create \
  --resource-group "$LAB_RG" \
  --name "$VM_NAME" \
  --image Ubuntu2404 \
  --size Standard_B1s \
  --admin-username azureuser \
  --generate-ssh-keys \
  --public-ip-sku Standard \
  --output table
```

**Por qué:** `Standard_B1s` minimiza coste en lab; `--generate-ssh-keys` simplifica SSH.
**Resultado esperado:** VM `Running` con IP pública (temporal para el lab).

### 2 — Verificar en portal

**Acción:** Virtual machines → `VM_NAME` → Overview (estado, tamaño, disco OS).
**Resultado esperado:** VM operativa en la misma región que el RG.

## Errores frecuentes

| Síntoma | Solución |
|---------|----------|
| Quota exceeded | Prueba otra región o tamaño `Standard_B1ls` |
| SSH keys | Usa `--generate-ssh-keys` o `--ssh-key-values @~/.ssh/id_rsa.pub` |
