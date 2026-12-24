---
id: RNF-C05
atributo: Disponibilidad
iso_25010_2023: Fiabilidad (disponibilidad)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C05 — Disponibilidad

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

El sistema está en servicio cuando se lo necesita, sobre todo durante los períodos de inscripción.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** BL-F0 no la menciona por separado; aparece por las caídas en los picos, que ya cubre RNF-C01. Fuera de los períodos de inscripción, una caída corta tiene alternativa. Sube a Crítico si hay períodos en los que no hay alternativa (IA-02).
- **Por qué impacto Alto:** Exige decidir redundancia, despliegue sin corte y ventanas de mantenimiento, todo limitado por la infraestructura municipal (RES-C03).

## Evidencia

- Reunión 03/12: caídas bajo alta demanda.
- Análisis: BL-F0 no menciona disponibilidad como atributo propio.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B06 — Disponibilidad durante una inscripción abierta

- **Origen:** Interpretado. Se desprende de las caídas mencionadas en la reunión. Ya estaba en la propuesta del 22/12.
- **Aplica a:** Sistema completo
- **Fuente del estímulo:** Ciudadanos y operadores
- **Estímulo:** Solicitudes durante un período de inscripción abierto
- **Artefacto:** Sistema completo
- **Entorno:** **No definido** (¿cuáles son los períodos críticos del año?)
- **Respuesta:** Atiende las solicitudes
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto tiempo sin servicio es tolerable en un período crítico y fuera de él? ¿Qué ventana de mantenimiento es aceptable?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué disponibilidad puede garantizar la infraestructura municipal?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B13 — Recuperación después de una caída en plena inscripción

- **Origen:** Interpretado. Propuesta nuestra a partir de las caídas de la reunión y de RN008 (nada se persiste hasta Guardar).
- **Aplica a:** HU-07, HU-01
- **Fuente del estímulo:** Falla del servidor o de la base de datos
- **Estímulo:** El sistema se cae mientras hay preinscripciones en curso
- **Artefacto:** Sistema completo
- **Entorno:** Pico de demanda
- **Respuesta:** Vuelve a estar en servicio y no pierde ninguna preinscripción que ya entregó comprobante (RN091). Lo que estaba a medio cargar se pierde, según RN008
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto puede durar la recuperación? ¿Es aceptable que el ciudadano tenga que volver a cargar lo que no llegó a enviar?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuánto tardó en volver la última vez? ¿Hay respaldo y procedimiento de recuperación documentados?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D5** — Caídas o indisponibilidad del último año: cuándo, cuánto duraron, causa
- **D11** — Infraestructura disponible en los servidores municipales (capacidad, base de datos, balanceo)

## Tensiones e ítems abiertos relacionados

- **IA-02** (Consecuencia de una falla): Qué es lo peor que pasa si el sistema falla (molestia, pérdida de datos, daño a personas)

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
