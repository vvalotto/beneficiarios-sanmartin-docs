---
id: RNF-C12
atributo: Mantenibilidad de las reglas de negocio
iso_25010_2023: Mantenibilidad (modificabilidad)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C12 — Mantenibilidad de las reglas de negocio

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Las condiciones de un beneficio se pueden cambiar sin programar ni desplegar una versión nueva.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** Es una de las razones de la reingeniería (reglas hardcodeadas), pero el sistema sirve hoy sin esto. Es el caso más discutible: si el PO lo ve como la razón del proyecto, lo va a querer Crítico.
- **Por qué impacto Alto:** Un motor o generador de reglas (pregunta de HU-04) define el modelo de dominio, la persistencia de las reglas y cómo se prueban.

## Evidencia

- HU-04, pregunta abierta: "Pensando en un generador de reglas / validaciones sobre beneficios (ej.: que lo pueda solicitar determinado género, determinada zona geográfica)…"
- Reunión 03/12: reglas de negocio hardcodeadas, sin motor de reglas.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B19 — Agregar una condición de elegibilidad a un beneficio

- **Origen:** Rescatado. HU-04 (pregunta abierta) y reunión 03/12.
- **Aplica a:** HU-04
- **Fuente del estímulo:** Administrador
- **Estímulo:** Necesita que un beneficio solo lo puedan solicitar personas de una zona o de un género determinado
- **Artefacto:** Configuración de beneficio
- **Entorno:** Beneficio en producción, con inscriptos
- **Respuesta:** **No definido.** Hoy requiere programar. La pregunta de HU-04 apunta a que lo configure el Administrador
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Con qué frecuencia aparece una condición nueva? ¿Cuánto se tarda hoy desde el pedido hasta que funciona?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuántas reglas están hoy en el código y dónde? ¿Qué tipos de condición cubrirían la mayoría de los casos?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D13** — Frecuencia con que se piden condiciones nuevas en los beneficios y cuánto se tarda hoy en implementarlas

## Tensiones e ítems abiertos relacionados

- **CP-C04** (RNF-C14 Multi-cliente vs RNF-C12 / plazos): Diseñar para varios municipios desde el inicio agrega complejidad que hay que justificar

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
