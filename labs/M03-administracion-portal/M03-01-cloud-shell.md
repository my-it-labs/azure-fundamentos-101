# M03-01 — Cloud Shell

[← Página anterior](README.md) · [Siguiente página →](M03-02-azure-cli.md)

### Objetivo

Activar Azure Cloud Shell y ejecutar comandos básicos contra tu suscripción.

### 1 — Abrir Cloud Shell

**Acción:** En portal, icono `>_` superior → elegir **Bash** → crear storage si lo pide (cuenta única por usuario).
**Por qué:** Shell administrada sin instalar CLI local.
**Resultado esperado:** Prompt con nombre de suscripción.

### 2 — Comandos iniciales

**Acción:**

```bash
az account show --output table
az group list --output table
```

**Por qué:** Verifica contexto y lista RGs (debe aparecer `LAB_RG`).
**Resultado esperado:** Tabla con tu RG del M02.

## Comprueba tu entendimiento

¿Diferencia entre Cloud Shell y Codespace del repo?
→ Cloud Shell en portal vs entorno del fork para guías/scripts locales.
