# M09-01 — Despliegue integrador

[← Página anterior](README.md) · [Siguiente página →](../../README.md)

### Objetivo

Verificar que tu entorno cumple el checklist del laboratorio final y documentar accesos; luego destruir el RG.

### Checklist de verificación

Marca cada ítem en portal o CLI:

| # | Recurso | Comprobación |
|---|---------|--------------|
| 1 | Resource Group | `LAB_RG` existe con tags curso |
| 2 | Virtual Network | VNet + subred `10.10.1.0/24` |
| 3 | NSG | Regla SSH asociada a subred |
| 4 | VM Linux | Running o deallocated; SSH OK |
| 5 | Storage Account | Contenedor `lab` con blob |
| 6 | Key Vault | Secreto `lab-demo` (opcional M07) |
| 7 | Monitor | Métrica CPU vista + alerta definida |
| 8 | Costes | Cost analysis filtrado por RG |

### 1 — Script de inventario

**Acción:**

```bash
source scripts/lab-vars.sh
az resource list --resource-group "$LAB_RG" --output table
```

**Resultado esperado:** Lista con VM, VNet, NSG, Storage, KV (si creados).

### 2 — Prueba de acceso VM

**Acción:** SSH a la VM y `curl -I http://archive.ubuntu.com` (salida a Internet).
**Resultado esperado:** HTTP 200 o redirect (conectividad saliente).

### 3 — Prueba storage

**Acción:** Descarga el blob subido en M06.
**Resultado esperado:** Contenido `azure lab`.

### 4 — Cleanup final

**Acción:**

```bash
./scripts/azure-cleanup.sh
```

**Por qué:** Evita costes tras el curso; obligatorio en trial.
**Resultado esperado:** RG en estado **Deleting** o eliminado.

## Cierre del curso

Has completado **Introducción a Microsoft Azure** (M01–M09). Conserva tu fork con guías y scripts; la infraestructura debe vivir solo en Azure durante el curso, no de forma permanente.

### Continuidad sugerida

- AZ-104 Administración
- AZ-305 Arquitectura
- Terraform / Bicep avanzado
- AKS, DevOps, Azure AI
