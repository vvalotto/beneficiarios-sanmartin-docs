---
id: RNF-C15
atributo: Capacidad de almacenamiento
iso_25010_2023: Eficiencia de desempeño (capacidad)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C15 — Capacidad de almacenamiento

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

El crecimiento de los adjuntos y del historial no degrada la base ni los respaldos.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** BL-F0 lo señala como problema actual (HU-01). No impide operar, pero empeora con el tiempo.
- **Por qué impacto Medio:** Sacar los adjuntos de la base (almacenamiento de archivos aparte) es una decisión de diseño acotada, pero afecta la migración de datos.

## Evidencia

- HU-01: "Los archivos almacenados en la base de datos hacen que sea una base muy grande."

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B22 — Crecimiento anual de los adjuntos

- **Origen:** Rescatado. HU-01 (problemas de calidad).
- **Aplica a:** HU-01, HU-04 (adjuntos)
- **Fuente del estímulo:** Operadores y ciudadanos que adjuntan documentos
- **Estímulo:** Un año de altas y preinscripciones con documentos adjuntos
- **Artefacto:** Almacenamiento de datos y adjuntos
- **Entorno:** Operación normal durante un año
- **Respuesta:** El crecimiento no afecta los tiempos de respuesta ni la duración de los respaldos
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto tiempo hay que conservar los adjuntos? ¿Se pueden archivar los de beneficios cerrados?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuánto mide hoy la base, cuánto son adjuntos y cuánto dura un respaldo?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D6** — Volumen de la base, de los adjuntos y de la auditoría, y crecimiento anual

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
