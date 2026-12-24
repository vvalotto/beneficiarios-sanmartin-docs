---
id: RNF-C06
atributo: Resiliencia ante fallas de integraciones
iso_25010_2023: Fiabilidad (tolerancia a fallas)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C06 — Resiliencia ante fallas de integraciones

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Cuando un sistema externo falla, el sistema sigue funcionando de forma degradada y avisa.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** Hay contingencia documentada para el padrón (RN006) y el trabajo puede seguir a mano. No hay evidencia de que una falla externa detenga el sistema entero.
- **Por qué impacto Medio:** Se resuelve con adaptadores por integración, tiempos de espera y modos degradados. Sube a Alto si se adopta la idea de exponer servicios para recibir datos en lugar de consumirlos (mejoras-generales), que cambia la dirección de las integraciones.

## Evidencia

- HU-01, RN006: si el padrón no responde, el alta continúa con carga manual.
- HU-22.2: consume 4 endpoints de Major. HU-22.3: sincroniza sedes con la Guía de Trámites cada 12 horas.
- mejoras-generales: "Que la aplicación exponga servicios para recibir datos y deje de consumir servicios de otros sistemas."

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B07 — El padrón no responde durante un alta

- **Origen:** Rescatado. HU-01, RN006. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-01
- **Fuente del estímulo:** Servicio de padrón municipal
- **Estímulo:** No responde o responde con error
- **Artefacto:** Alta de destinatario
- **Entorno:** Dependencia externa caída
- **Respuesta:** Informa la situación sin bloquear y habilita la carga manual (RN006)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto puede esperar el operador antes de pasar a carga manual?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuál es el tiempo de respuesta normal del padrón y con qué frecuencia falla?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B14 — Falla de la sincronización de sedes con la Guía de Trámites

- **Origen:** Rescatado. HU-22.3 (sincronización automática cada 12 horas). La respuesta ante la falla no está en BL-F0.
- **Aplica a:** HU-22.3
- **Fuente del estímulo:** Servicio web de la Guía de Trámites
- **Estímulo:** No responde o devuelve datos inválidos en la sincronización programada
- **Artefacto:** Importación de sedes
- **Entorno:** Dependencia externa caída o con datos inconsistentes
- **Respuesta:** **No definido.** Opciones a discutir: conservar las sedes anteriores, reintentar y avisar al Administrador
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Qué pasa hoy en la operación si las sedes quedan desactualizadas un día?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Hoy se detecta cuando falla la sincronización? ¿Alguien se entera?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D9** — Frecuencia de fallas y tiempos de respuesta del padrón, Major y Guía de Trámites

## Tensiones e ítems abiertos relacionados

- **IA-05** (ESC-B07, ESC-B14): Si el mismo comportamiento ante fallas aplica a Major, Guía de Trámites, Google Maps y Autenticar

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
