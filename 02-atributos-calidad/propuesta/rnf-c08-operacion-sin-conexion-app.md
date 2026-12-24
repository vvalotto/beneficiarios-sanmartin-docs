---
id: RNF-C08
atributo: Operación sin conexión de la app del coordinador
iso_25010_2023: Fiabilidad (tolerancia a fallas)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C08 — Operación sin conexión de la app del coordinador

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

El coordinador puede registrar asistencia sin señal y los datos se sincronizan después sin pérdidas.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** HU-06 lo menciona, pero no se sabe cuántas sedes trabajan sin señal (D10). Si son muchas, sube a Crítico porque sin esto no se toma asistencia.
- **Por qué impacto Alto:** Una app que trabaja sin conexión necesita almacenamiento local, sincronización y resolución de conflictos, y choca con el control de cupo en línea (CP-C03).

## Evidencia

- HU-06: "Sincronización online y offline".
- HU-06, RN064: con cupo completo se bloquea el ingreso de no inscriptos.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B09 — Asistencia sin conectividad

- **Origen:** Rescatado. HU-06. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-06
- **Fuente del estímulo:** Coordinador
- **Estímulo:** Registra asistencia sin conexión a internet
- **Artefacto:** App móvil, registro de asistencia
- **Entorno:** Sin conectividad en la sede
- **Respuesta:** Guarda el registro y lo sincroniza al recuperar la conexión. Se desprende de HU-06; **a confirmar**
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto tiempo puede estar un coordinador sin conexión y cuántos registros puede acumular?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿La app actual ya trabaja sin conexión o es un pedido nuevo?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B15 — Dos coordinadores sin conexión superan el cupo

- **Origen:** Interpretado. Propuesta nuestra a partir de RN064 y de la tensión CP-C03.
- **Aplica a:** HU-06 (RN064, RN065)
- **Fuente del estímulo:** Dos coordinadores de la misma actividad
- **Estímulo:** Registran asistentes no inscriptos sin conexión y, al sincronizar, entre los dos superan el cupo
- **Artefacto:** App móvil y backend, sincronización
- **Entorno:** Conectividad intermitente
- **Respuesta:** **No definido.** Opciones a discutir: aceptar el excedente y avisar, reservar cupo por coordinador antes de salir, o rechazar los últimos registros
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Qué es peor: que entre una persona de más o que quede afuera alguien que estaba presente?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cómo se resuelven hoy los registros que llegan tarde?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D10** — Conectividad en las sedes donde se toma asistencia

## Tensiones e ítems abiertos relacionados

- **CP-C03** (RNF-C08 Operación sin conexión vs control de cupo (RN064)): Con registros sin conexión, el cupo puede quedar excedido hasta sincronizar

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
