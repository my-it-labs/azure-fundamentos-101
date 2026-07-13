# M01 — Introducción al Cloud Computing

[← Página anterior](../../README.md) · [Siguiente página →](M01-01-acceso-portal.md)

> [!NOTE]
> **Cómo funciona este módulo.** Teoría → demostración guiada → laboratorios.

## Qué aprenderás

- Diferenciar modelos **IaaS, PaaS y SaaS** y tipos de cloud (público, privado, híbrido).
- Entender regiones, zonas de disponibilidad y **responsabilidad compartida**.
- Acceder al **Portal de Azure** y orientarte en el entorno.

## Teoría

### Modelos de servicio

| Modelo | Tú gestionas | Proveedor gestiona | Ejemplo Azure |
|--------|--------------|-------------------|---------------|
| **IaaS** | SO, apps, datos | Hardware, red física | Virtual Machines |
| **PaaS** | Apps y datos | Runtime, SO | App Service |
| **SaaS** | Configuración/uso | Todo el stack | Microsoft 365 |

### Conceptos clave

- **Región** — ubicación geográfica del datacenter (`westeurope`, `eastus`, …).
- **Availability Zone** — datacenters aislados dentro de una región (alta disponibilidad).
- **Escalabilidad / elasticidad** — crecer o reducir capacidad según demanda.
- **Responsabilidad compartida** — el proveedor cuida *de la nube*; tú cuidas *en la nube* (datos, acceso, configuración según el modelo).

> [!IMPORTANT]
> En **IaaS** (VM) tú parcheas el SO. En **PaaS** (App Service) Azure parchea el runtime.

## Demostración guiada

> Recorrido del formador en el portal (tono descriptivo).

1. Tras iniciar sesión en [portal.azure.com](https://portal.azure.com), la barra superior muestra la suscripción activa y el directorio (tenant) Entra ID.
2. El buscador central localiza servicios («Virtual machines», «Storage accounts»).
3. En **Help + support** o **Subscriptions** se visualiza el tipo de suscripción (Trial, Pay-As-You-Go, etc.).

## Ahora practica tú

| Lab | Título | Qué harás |
|-----|--------|-----------|
| M01-01 | [Acceso al portal](M01-01-acceso-portal.md) | Login, suscripción, preflight |
| M01-02 | [Modelos cloud](M01-02-modelos-cloud.md) | Clasificar escenarios IaaS/PaaS/SaaS |

→ Empieza por **[M01-01](M01-01-acceso-portal.md)**.
