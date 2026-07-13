# M05-01 — Virtual Network

[← Página anterior](README.md) · [Siguiente página →](M05-02-network-security-group.md)

### Objetivo

Crear VNet y subred para el laboratorio; opcional: NIC de VM en la subred (si recreas VM).

### 1 — VNet

**Acción:**

```bash
source scripts/lab-vars.sh
VNET="${LAB_PREFIX}-vnet"
az network vnet create \
  --resource-group "$LAB_RG" \
  --name "$VNET" \
  --address-prefix 10.10.0.0/16 \
  --subnet-name default \
  --subnet-prefix 10.10.1.0/24 \
  --output table
```

**Resultado esperado:** VNet y subred `default` creadas.

### 2 — Portal

**Acción:** Virtual networks → diagrama de subredes.
**Resultado esperado:** CIDR `10.10.0.0/16` visible.
