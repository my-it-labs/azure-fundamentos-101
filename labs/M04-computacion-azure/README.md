# M04 — Computación en Azure

[← Página anterior](../M03-administracion-portal/M03-02-azure-cli.md) · [Siguiente página →](M04-01-crear-vm.md)

## Qué aprenderás

- Crear **VM Linux**, discos e imágenes.
- Conectar por **SSH**, gestionar estado (start/stop/deallocate).
- Conocer **App Service**, **Container Apps** y visión de **AKS** (sin desplegar clúster completo).

## Teoría

| Servicio | Tipo | Uso típico |
|----------|------|------------|
| **Virtual Machines** | IaaS | Control total SO |
| **App Service** | PaaS | Web/API managed |
| **Container Apps** | PaaS | Contenedores serverless |
| **AKS** | PaaS | Kubernetes managed |

**Availability Set / Zone** — tolerancia a fallos a nivel datacenter.

## Demostración guiada

> Formador crea VM `Standard_B1s`, Ubuntu LTS, autenticación SSH, sin IP pública innecesaria hasta M05.

## Ahora practica tú

| Lab | Título | Qué harás |
|-----|--------|-----------|
| M04-01 | [Crear VM](M04-01-crear-vm.md) | VM Linux en RG |
| M04-02 | [Acceso SSH](M04-02-acceso-ssh.md) | Conexión y gestión |

→ **[M04-01](M04-01-crear-vm.md)**
