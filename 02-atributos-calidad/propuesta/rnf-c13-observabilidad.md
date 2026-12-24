---
id: RNF-C13
atributo: Observabilidad
iso_25010_2023: Transversal (no es característica de la norma)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C13 — Observabilidad

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Cuando algo deja de funcionar, el sistema lo avisa y permite encontrar la causa.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** BL-F0 documenta un caso concreto (RN052) y la reunión menciona caídas cuya causa hay que poder diagnosticar.
- **Por qué impacto Medio:** Requiere registro, métricas y alertas como aspecto transversal, y acordar con la Muni qué herramientas hay en sus servidores.

## Evidencia

- HU-23, RN052: "Un valor o URL mal escrito deja inoperativa la función asociada sin emitir un mensaje de error claro."
- HU-20, RN045: existen los roles ROL_MONITORING y ROL_DEBUG.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B20 — Parámetro de integración mal configurado

- **Origen:** Rescatado. HU-23, RN052.
- **Aplica a:** HU-23
- **Fuente del estímulo:** Administrador
- **Estímulo:** Guarda una URL o un parámetro de integración con un error
- **Artefacto:** Parámetros generales e integraciones
- **Entorno:** Operación normal
- **Respuesta:** Avisa del error al guardar o, como máximo, al primer uso, indicando qué integración falla
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto tiempo pasó la última vez entre el error de configuración y que alguien se diera cuenta?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué registro y monitoreo hay hoy? ¿Qué hacen ROL_MONITORING y ROL_DEBUG?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D5** — Caídas o indisponibilidad del último año: cuándo, cuánto duraron, causa

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
