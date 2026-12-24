---
id: RNF-C02
atributo: Rendimiento de reportes
iso_25010_2023: Eficiencia de desempeño (comportamiento temporal)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C02 — Rendimiento de reportes

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Los reportes y consultas pesadas terminan en tiempos aceptables y no degradan la operación.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** Hoy hay reportes muy lentos, pero el sistema sigue cumpliendo su propósito: el operador espera o reintenta. Sube a Crítico si los reportes son los que tiran abajo el sistema en los picos (ESC-B10).
- **Por qué impacto Alto:** La reunión ya propuso desacoplar los reportes del transaccional (CQRS). Esa decisión cambia el modelo de datos y el despliegue.

## Evidencia

- HU-17: "Performance: El reporte de Campos Dinámicos es muy lento."
- HU-05: "Suele demorar."
- Reunión 03/12: caídas bajo alta demanda por reportes grandes; reportes dinámicos complejos por modelo de datos degradado; propuesta de desacoplar reportes del transaccional (CQRS).

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B03 — Reporte de Campos Dinámicos

- **Origen:** Rescatado. HU-17, RN036. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-17
- **Fuente del estímulo:** Operador o Administrador
- **Estímulo:** Genera el reporte de Campos Dinámicos de un beneficio (con el filtro mínimo de RN036)
- **Artefacto:** Consultas y reportes
- **Entorno:** Operación normal. Cantidad de registros del beneficio: **No definido** (D4)
- **Respuesta:** Muestra los resultados y permite exportarlos a Excel (HU-17)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto es razonable esperar este reporte para el beneficio más grande?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuánto tarda hoy y con cuántos registros?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B10 — Reporte pesado durante un pico de inscripción

- **Origen:** Rescatado. Reunión 03/12: "caídas bajo alta demanda (inscripciones masivas, reportes grandes)". El escenario combina las dos causas; la combinación es interpretación nuestra.
- **Aplica a:** HU-17, HU-07
- **Fuente del estímulo:** Operador o Administrador
- **Estímulo:** Genera un reporte pesado (Campos Dinámicos o Documentos Adjuntos)
- **Artefacto:** Sistema completo
- **Entorno:** Pico de preinscripciones en curso (ESC-B01)
- **Respuesta:** El reporte se genera sin degradar la preinscripción de los ciudadanos
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Qué es más importante en ese momento: que el reporte salga o que la inscripción no se frene? ¿Se puede postergar el reporte?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Hoy los reportes y la inscripción comparten base y servidor? ¿Qué pasó en la última caída?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D4** — Tiempo actual del reporte de Campos Dinámicos y registros del beneficio más grande
- **D5** — Caídas o indisponibilidad del último año: cuándo, cuánto duraron, causa

## Tensiones e ítems abiertos relacionados

- **CP-C05** (RNF-C01 Picos vs RNF-C02 Reportes): Si reportes e inscripción comparten recursos, uno degrada al otro. Separarlos (CQRS, propuesto en la reunión) cuesta complejidad y consistencia diferida en los reportes

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
