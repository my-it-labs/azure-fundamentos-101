# M05-02 — Network Security Group

[← Página anterior](M05-01-virtual-network.md) · [Siguiente página →](../M06-almacenamiento-azure/README.md)

### Objetivo

Crear NSG con regla SSH (22) y asociarlo a la subred o NIC de la VM.

### 1 — NSG y regla SSH

**Acción:**

```bash
source scripts/lab-vars.sh
NSG="${LAB_PREFIX}-nsg"
az network nsg create -g "$LAB_RG" -n "$NSG"
az network nsg rule create \
  --resource-group "$LAB_RG" \
  --nsg-name "$NSG" \
  --name AllowSSH \
  --priority 1000 \
  --access Allow \
  --protocol Tcp \
  --destination-port-range 22 \
  --source-address-prefixes "$(curl -s ifconfig.me)/32"
```

**Por qué:** Restringe SSH a tu IP actual (mejor práctica que `*` en producción).
**Resultado esperado:** Regla `AllowSSH` en NSG.

### 2 — Asociar a subred

**Acción:**

```bash
az network vnet subnet update \
  --resource-group "$LAB_RG" \
  --vnet-name "${LAB_PREFIX}-vnet" \
  --name default \
  --network-security-group "$NSG"
```

**Resultado esperado:** Subred con NSG asociado.

## Reto

Añade regla **Deny** de prioridad 2000 para todo lo demás (opcional, entender prioridades).
