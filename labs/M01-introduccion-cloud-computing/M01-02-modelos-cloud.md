# M01-02 — Modelos cloud

[← Página anterior](M01-01-acceso-portal.md) · [Siguiente página →](../M02-arquitectura-azure/README.md)

### Objetivo

Clasificar escenarios reales según IaaS, PaaS o SaaS y relacionarlos con servicios Azure.

### 1 — Tabla de clasificación

**Acción:** Para cada escenario, indica el modelo y un servicio Azure de ejemplo:

| Escenario | Modelo | Servicio Azure |
|-----------|--------|----------------|
| VM Linux que administras con SSH | | |
| API en App Service sin gestionar IIS | | |
| Correo Outlook 365 | | |
| SQL Database administrada | | |
| Disco de una VM | | |

**Por qué:** Associate/fundamentos exigen distinguir responsabilidades.
**Resultado esperado:** Tabla completada (ver solución abajo).

### 2 — Responsabilidad compartida

**Acción:** Para **IaaS (VM)** lista dos responsabilidades tuyas y dos de Microsoft.
**Por qué:** Base de seguridad y operación (M07, M08).
**Resultado esperado:** Lista coherente (parches SO vs hardware físico).

## Comprueba tu entendimiento

**Híbrido**
Describe un caso de cloud **híbrido** en una empresa (una frase).
→ On-prem + Azure conectados (ExpressRoute/VPN) o Active Directory híbrido.

## Reto

<details>
<summary>Ver solución clasificación</summary>

| Escenario | Modelo | Servicio |
|-----------|--------|----------|
| VM Linux SSH | IaaS | Azure VM |
| API App Service | PaaS | App Service |
| Outlook 365 | SaaS | Microsoft 365 |
| SQL Database | PaaS | Azure SQL |
| Disco VM | IaaS | Managed Disk |

</details>
