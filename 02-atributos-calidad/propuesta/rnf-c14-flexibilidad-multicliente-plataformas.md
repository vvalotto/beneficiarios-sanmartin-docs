---
id: RNF-C14
atributo: Flexibilidad: multi-cliente y plataformas
iso_25010_2023: Flexibilidad (adaptabilidad)
clasificacion_propuesta: Deseable
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C14 — Flexibilidad: multi-cliente y plataformas

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

El sistema puede usarlo otro municipio con su propia identidad, y la app puede llegar a iOS.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Deseable** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Deseable:** Está en las ideas generales de BL-F0, no como necesidad actual. Depende de una decisión de alcance (IA-06).
- **Por qué impacto Alto:** Multi-cliente obliga a separar datos y configuración por cliente desde el inicio; agregarlo después es muy caro. Por eso conviene decidir el alcance antes de la arquitectura aunque la prioridad sea baja.

## Evidencia

- mejoras-generales: "Escalabilidad / multi cliente", "Que se pueda configurar la identidad visual", "La aplicación móvil hoy es solo Android".
- Reunión 03/12: app en Expo, portable pero no publicada en iOS.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B21 — Incorporar un segundo municipio

- **Origen:** Rescatado. mejoras-generales (multi cliente, identidad visual configurable).
- **Aplica a:** Sistema completo
- **Fuente del estímulo:** Otro municipio interesado
- **Estímulo:** Pide usar el sistema con sus propios beneficios, usuarios e identidad visual
- **Artefacto:** Sistema completo
- **Entorno:** Sistema en producción para San Martín
- **Respuesta:** Se habilita el nuevo cliente sin ver ni afectar los datos de San Martín
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Hay un interesado concreto o es una posibilidad? ¿Quién decide si entra en el alcance?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Instancias separadas por municipio o una sola instancia compartida?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- Ninguno del pedido de datos.

## Tensiones e ítems abiertos relacionados

- **CP-C04** (RNF-C14 Multi-cliente vs RNF-C12 / plazos): Diseñar para varios municipios desde el inicio agrega complejidad que hay que justificar
- **IA-06** (RNF-C14): Si multi-cliente entra en el alcance (decisión de alcance, no de calidad)

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
