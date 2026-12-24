---
id: RNF-C10
atributo: Usabilidad del backoffice
iso_25010_2023: Capacidad de interacción (facilidad de aprendizaje y de uso)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Bajo
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C10 — Usabilidad del backoffice

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Los operadores entienden qué están cargando y qué efecto tiene, sobre todo al configurar un beneficio.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Bajo** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** Es una queja concreta de BL-F0 (HU-04) y de la reunión (recorrido del administrador), pero hoy se trabaja igual.
- **Por qué impacto Bajo:** Se resuelve en el diseño de la interfaz (asistente por pasos, indicador de progreso) sin afectar la estructura.

## Evidencia

- HU-04: "Al usuario le resulta complejo identificar qué está llenando y para qué (qué impacto tendrá)"; más de 40 campos.
- HU-07: el alta es larga, se pide poder guardarla en etapas.
- Reunión 03/12: simplificar roles y el recorrido del administrador.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B17 — Configurar un beneficio nuevo

- **Origen:** Rescatado. HU-04 (AS-IS y problemas de calidad).
- **Aplica a:** HU-04
- **Fuente del estímulo:** Asistente administrador con experiencia media
- **Estímulo:** Configura un beneficio nuevo completo (datos, niveles, sedes, roles, propiedades y adjuntos)
- **Artefacto:** Alta y configuración de beneficio
- **Entorno:** Operación normal
- **Respuesta:** Completa la configuración sabiendo en cada paso qué impacto tiene lo que carga
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto tarda hoy configurar un beneficio? ¿Cuántos errores de configuración aparecen después?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: Sin pregunta técnica específica: es un atributo de diseño de interfaz.
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D12** — Tiempo que lleva configurar un beneficio y errores de configuración frecuentes

## Tensiones e ítems abiertos relacionados

- **CP-C01** (RNF-C04 Privacidad vs RNF-C10 Usabilidad): No precargar datos por DNI (RN069) hace más larga la carga para el vecino que ya está registrado

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
