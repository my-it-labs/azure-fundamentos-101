# M08-02 — Cost Management

[← Página anterior](M08-01-metricas-alertas.md) · [Siguiente página →](../M09-laboratorio-final/README.md)

### Objetivo

Consultar costes por resource group y recomendaciones de Advisor.

### 1 — Cost analysis

**Acción:** Portal → **Cost Management + Billing** → Cost analysis → filtro por resource group `LAB_RG`.
**Resultado esperado:** Desglose con VM y storage como principales partidas.

### 2 — Advisor

**Acción:** **Advisor** → Cost / Security / Reliability → revisa 3 recomendaciones.
**Resultado esperado:** Lista de sugerencias (pueden ser genéricas en trial).

## Buenas prácticas (checklist)

- [ ] Tags en todos los recursos
- [ ] VMs deallocated fuera de horario lab
- [ ] NSG sin `Any :*` en producción
- [ ] Cleanup RG al terminar
