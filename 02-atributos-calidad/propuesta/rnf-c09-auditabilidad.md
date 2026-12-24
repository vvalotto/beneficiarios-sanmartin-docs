---
id: RNF-C09
atributo: Auditabilidad
iso_25010_2023: Seguridad (responsabilidad)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C09 — Auditabilidad

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Se puede saber quién creó, modificó o eliminó cada registro, con el antes y el después.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** BL-F0 lo marca "Mantener" (HU-25) y ya existe. Es importante para el control, pero el sistema opera aunque la consulta sea incómoda.
- **Por qué impacto Medio:** Hay que decidir dónde y cómo se guarda la auditoría (en la misma base o aparte, eventos o tablas espejo). Se puede resolver como aspecto transversal.

## Evidencia

- HU-25: "Mantener"; RN057: los registros de auditoría con detalle antes y después no se pueden editar ni eliminar.
- HU-18, RN040: la baja lógica conserva el historial de auditoría.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B16 — Rastrear quién cambió el beneficio de una persona

- **Origen:** Rescatado. HU-25, RN057.
- **Aplica a:** HU-25
- **Fuente del estímulo:** Administrador
- **Estímulo:** Consulta el historial de un destinatario para saber quién le modificó un beneficio
- **Artefacto:** Consulta de auditoría
- **Entorno:** Operación normal, con años de historial
- **Respuesta:** Muestra en orden cronológico quién hizo cada cambio y el antes y el después, sin posibilidad de editarlo (RN057)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Para qué se consulta hoy la auditoría (reclamos, controles externos)? ¿Cuánto tiempo hay que conservarla?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuánto ocupa hoy la auditoría y cuánto tarda la consulta?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D6** — Volumen de la base, de los adjuntos y de la auditoría, y crecimiento anual

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
