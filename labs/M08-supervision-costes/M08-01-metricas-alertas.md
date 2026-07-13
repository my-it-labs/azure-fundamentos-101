# M08-01 — Métricas y alertas

[← Página anterior](README.md) · [Siguiente página →](M08-02-cost-management.md)

### Objetivo

Visualizar métricas de la VM y crear una alerta sencilla de CPU.

### 1 — Métricas

**Acción:** Portal → VM → **Metrics** → añade **Percentage CPU** (últimas 24 h).
**Resultado esperado:** Gráfico con datos si la VM estuvo running.

### 2 — Alerta

**Acción:** Monitor → **Alerts** → Create → selecciona recurso VM → condición CPU > 80% (5 min) → action group email (opcional).
**Por qué:** Introduce ciclo métrica → alerta → acción.
**Resultado esperado:** Regla de alerta creada (puede estar en estado no disparado).

### 3 — Activity Log

**Acción:** VM → **Activity log** → filtra operaciones de creación.
**Resultado esperado:** Eventos `Create or Update Virtual Machine`.
