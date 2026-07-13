# M01-01 — Acceso al portal

[← Página anterior](README.md) · [Siguiente página →](M01-02-modelos-cloud.md)

### Objetivo

Iniciar sesión en Azure, configurar variables del lab y validar suscripción con `azure-preflight.sh`.

### Prerrequisitos

- Cuenta Microsoft.
- Suscripción Azure activa.

### 1 — Fork y Codespace (opcional)

**Acción:** Fork del repo → **Codespaces → Create**. O trabaja en local con Azure CLI instalado.
**Por qué:** El repo concentra guías y scripts; los recursos viven en tu suscripción Azure.
**Resultado esperado:** Terminal en la raíz del repo.

### 2 — Variables del lab

**Acción:**

```bash
cp scripts/lab-vars.example scripts/lab-vars.sh
# Edita LAB_SUFFIX (único) y AZURE_LOCATION
```

**Por qué:** Evita colisiones de nombres entre alumnos y facilita cleanup.
**Resultado esperado:** `LAB_PREFIX` tipo `lab-az101-tualias`.

### 3 — Login Azure

**Acción:**

```bash
az login
./scripts/azure-preflight.sh
```

**Por qué:** Confirma suscripción y variables antes de crear recursos.
**Resultado esperado:** Salida `OK` con nombre de suscripción.

### 4 — Explorar portal

**Acción:** Abre [portal.azure.com](https://portal.azure.com). Localiza: **Home**, **Subscriptions**, **Resource groups** (vacío o con recursos previos), buscador de servicios.
**Por qué:** M02+ crearán recursos desde portal y CLI.
**Resultado esperado:** Suscripción correcta seleccionada (esquina superior).

## Comprueba tu entendimiento

**Suscripción activa**
En portal → Subscriptions, anota el **Subscription ID** y el **nombre** mostrados.
→ Coinciden con `az account show`.

## Errores frecuentes

| Síntoma | Causa | Solución |
|---------|-------|----------|
| `az login` falla | Bloqueo corporativo | Usa `az login --use-device-code` |
| Suscripción disabled | Trial expirado | Renueva o usa for Students |
| Sin permisos | Rol insuficiente | Pide Contributor en la suscripción |
