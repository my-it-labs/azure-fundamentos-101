# M07-01 — RBAC

[← Página anterior](README.md) · [Siguiente página →](M07-02-key-vault.md)

### Objetivo

Revisar asignaciones de rol en el RG y simular mínimo privilegio (asignar **Reader** a un grupo si el tenant lo permite, o documentar en portal).

**Acción:**

```bash
source scripts/lab-vars.sh
az role assignment list --resource-group "$LAB_RG" --output table
az role assignment list --assignee "$(az account show --query user.name -o tsv)" --output table
```

**Por qué:** Entiendes qué permisos tienes antes de M09.
**Resultado esperado:** Tu usuario con Contributor/Owner en la suscripción o RG.

## Comprueba tu entendimiento

¿Qué puede hacer un **Reader** que un **Contributor** no debería necesitar para solo auditar?
→ Ver recursos sin crear/borrar.
