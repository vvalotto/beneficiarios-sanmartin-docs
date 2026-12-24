---
id: RNF-C11
atributo: Accesibilidad
iso_25010_2023: Capacidad de interacción (inclusividad, accesibilidad)
clasificacion_propuesta: Deseable
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Bajo
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C11 — Accesibilidad

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Personas con discapacidad pueden usar el formulario web y la app.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Deseable** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Bajo** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Deseable:** No aparece en BL-F0 ni en la reunión: es una propuesta nuestra. Sube si aplica una norma de accesibilidad a los sitios del Estado (IA-07).
- **Por qué impacto Bajo:** Se resuelve en el diseño de la interfaz y con controles automáticos.

## Evidencia

- Análisis: el formulario y la app los usa el público general (HU-07, HU-10). Ninguna fuente lo menciona.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B18 — Preinscripción con lector de pantalla

- **Origen:** Interpretado. Propuesta nuestra.
- **Aplica a:** HU-07
- **Fuente del estímulo:** Ciudadano con baja visión que usa lector de pantalla
- **Estímulo:** Completa una preinscripción en el formulario web
- **Artefacto:** Formulario web público
- **Entorno:** Operación normal
- **Respuesta:** Puede completarla y obtener el comprobante sin ayuda de otra persona
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Hay reclamos o pedidos de accesibilidad? ¿Aplica alguna norma a los sitios de la Municipalidad?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: Sin pregunta técnica específica: se verifica con herramientas de accesibilidad.
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- Ninguno del pedido de datos.

## Tensiones e ítems abiertos relacionados

- **CP-C02** (RNF-C03 Seguridad vs RNF-C01 / RNF-C11): 2FA y reCAPTCHA en el formulario público agregan fricción y pueden afectar la accesibilidad en el pico
- **IA-07** (RNF-C11): Si alguna norma de accesibilidad aplica al formulario y a la app municipales

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
