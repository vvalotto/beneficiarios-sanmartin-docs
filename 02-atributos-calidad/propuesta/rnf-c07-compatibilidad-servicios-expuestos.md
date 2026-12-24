---
id: RNF-C07
atributo: Compatibilidad de los servicios expuestos
iso_25010_2023: Compatibilidad (interoperabilidad)
clasificacion_propuesta: Crítico
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C07 — Compatibilidad de los servicios expuestos

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Los sistemas que hoy consumen estadoBeneficios y GetBeneficiosCapacitacion siguen funcionando con el sistema nuevo.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Crítico** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Crítico:** La reunión lo planteó como algo que no se puede romper (RES-C05). Si los consumidores dejan de funcionar, el reemplazo no se puede poner en producción.
- **Por qué impacto Medio:** Se protege con una capa de contrato y tests de contrato (Base Operativa §7) sin condicionar la estructura interna. Sube a Alto si los contratos exponen el modelo de datos actual y obligan a mantenerlo.

## Evidencia

- servicios-expuestos.md: estadoBeneficios (por CUIT) y GetBeneficiosCapacitacion (por id de beneficio).
- Reunión 03/12: preservar los contratos de los servicios expuestos, no romper consumidores.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B08 — Versión nueva con consumidores existentes

- **Origen:** Rescatado. servicios-expuestos.md y reunión 03/12. Ya estaba en la propuesta del 22/12.
- **Aplica a:** estadoBeneficios, GetBeneficiosCapacitacion
- **Fuente del estímulo:** Equipo de desarrollo
- **Estímulo:** Se despliega una versión nueva del sistema
- **Artefacto:** Servicios expuestos
- **Entorno:** Consumidores actuales en producción. Quiénes son: **No definido** (OBS-03)
- **Respuesta:** Los consumidores siguen funcionando sin cambios de su lado
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Se puede acordar con los consumidores un período de convivencia de versiones?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Existe especificación del contrato para verificarlo automáticamente?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D8** — Consumidores de los servicios expuestos y especificación de cada contrato

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
