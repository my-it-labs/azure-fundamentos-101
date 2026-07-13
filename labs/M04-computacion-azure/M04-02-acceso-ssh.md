# M04-02 — Acceso SSH

[← Página anterior](M04-01-crear-vm.md) · [Siguiente página →](../M05-redes-azure/README.md)

### Objetivo

Conectar por SSH, ejecutar comandos básicos y deallocar la VM para ahorrar coste.

### 1 — SSH

**Acción:**

```bash
source scripts/lab-vars.sh
VM_NAME="${LAB_PREFIX}-vm01"
IP=$(az vm show -d -g "$LAB_RG" -n "$VM_NAME" --query publicIps -o tsv)
ssh azureuser@"$IP"
```

**Por qué:** Valida conectividad y credenciales generadas.
**Resultado esperado:** Shell Linux en la VM (`uname -a`).

### 2 — Gestión de estado

**Acción:**

```bash
az vm deallocate --resource-group "$LAB_RG" --name "$VM_NAME"
az vm start --resource-group "$LAB_RG" --name "$VM_NAME"
```

**Por qué:** **Deallocate** detiene facturación de compute (conserva discos).
**Resultado esperado:** Estado `VM deallocated` / `VM running`.

## Comprueba tu entendimiento

¿Diferencia entre **Stop** y **Deallocate**?
→ Deallocate libera compute; stop puede seguir facturando según configuración.
