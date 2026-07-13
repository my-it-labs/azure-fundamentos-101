# M02 — Arquitectura de Microsoft Azure

[← Página anterior](../M01-introduccion-cloud-computing/M01-02-modelos-cloud.md) · [Siguiente página →](M02-01-resource-groups.md)

> [!NOTE]
> **Cómo funciona este módulo.** Teoría → demostración guiada → laboratorios.

## Qué aprenderás

- Jerarquía **tenant → suscripción → resource group → recurso**.
- Uso de **tags**, **locks** y convenciones de nombre.
- Crear y organizar **Resource Groups** con ARM.

## Teoría

```text
Microsoft Entra ID (tenant)
 └── Subscription(es)
      └── Resource Group
           └── Recursos (VM, VNet, Storage, …)
```

| Concepto | Descripción |
|----------|-------------|
| **Tenant** | Directorio Entra ID (identidades) |
| **Subscription** | Contenedor de facturación y límites |
| **Resource Group** | Ciclo de vida y permisos de un conjunto de recursos |
| **ARM** | Azure Resource Manager — API/plantillas de despliegue |
| **Tags** | Metadatos clave=valor (coste, owner, env) |

## Demostración guiada

> Formador muestra un RG con tags `course=azure-101`, `owner=formador` y un **Read-only lock** en un recurso de demo.

## Ahora practica tú

| Lab | Título | Qué harás |
|-----|--------|-----------|
| M02-01 | [Resource Groups](M02-01-resource-groups.md) | Crear RG con Bicep/CLI |
| M02-02 | [Tags y locks](M02-02-tags-locks.md) | Etiquetar y proteger |

→ **[M02-01](M02-01-resource-groups.md)**
