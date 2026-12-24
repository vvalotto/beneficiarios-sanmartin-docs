---
id: RNF-C01
atributo: Rendimiento y escalabilidad en picos
iso_25010_2023: Eficiencia de desempeño (comportamiento temporal y capacidad)
clasificacion_propuesta: Crítico
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: Sí
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C01 — Rendimiento y escalabilidad en picos

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

El sistema responde en tiempos aceptables cuando muchas personas se inscriben a la vez.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Crítico** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **Sí** | _(se deriva de los dos anteriores)_ |

- **Por qué Crítico:** Es el problema más citado en las dos fuentes y el que hoy produce caídas. Si la inscripción de un beneficio masivo no funciona, el sistema no cumple su propósito.
- **Por qué impacto Alto:** Condiciona el despliegue (escalado horizontal, balanceo), el acceso a datos y la separación entre inscripción y backoffice, y depende de la infraestructura municipal (RES-C03).

## Evidencia

- HU-03: "Debe soportar grandes volúmenes / picos de demanda. Ej.: colonia de vacaciones en verano. En esas situaciones actualmente funciona lento."
- HU-07: "Soportar alta concurrencia" y "Stress: Soportar alto volumen (en momentos picos)".
- Reunión 03/12: caídas bajo alta demanda (inscripciones masivas); mejorar desempeño en picos.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B01 — Pico de preinscripciones por el formulario web

- **Origen:** Rescatado. HU-03, HU-07, RN091, RN072. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-07
- **Fuente del estímulo:** Ciudadanos que usan el formulario web público (HU-07)
- **Estímulo:** Muchas preinscripciones simultáneas al abrirse un beneficio de alta demanda, como la colonia de vacaciones (HU-03, HU-07)
- **Artefacto:** Preinscripción desde el formulario web
- **Entorno:** Pico de demanda. Volumen: **No definido** (D1, D2)
- **Respuesta:** Registra la preinscripción y entrega el comprobante (RN091); envía el mail si corresponde (RN072)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuánto puede esperar una persona la confirmación antes de considerar que el sistema falló?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuántas preinscripciones por minuto soporta hoy la infraestructura municipal, y qué pasó en el último pico?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B02 — Aprobación masiva durante el pico

- **Origen:** Rescatado. HU-03 (problemas de calidad y excepciones). Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-03
- **Fuente del estímulo:** Operador (Asistente, Asistente administrador o Administrador)
- **Estímulo:** Ejecuta "Aprobar seleccionados" sobre un lote grande de preinscripciones
- **Artefacto:** Aprobación de preinscripciones
- **Entorno:** Pico de demanda (HU-03). Tamaño del lote: **No definido** (D3)
- **Respuesta:** Aprueba las válidas y deja en "Error" las fallidas, sin frenar el resto (HU-03)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuántas solicitudes se aprueban de una vez y en cuánto tiempo tendría que terminar?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Cuánto tarda hoy un lote típico?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D1** — Preinscripciones por hora en la apertura de la última colonia de vacaciones y de otros picos
- **D2** — Usuarios concurrentes máximos en backoffice y formulario
- **D3** — Tamaño típico de lote en "Aprobar seleccionados" y cuánto tarda hoy
- **D11** — Infraestructura disponible en los servidores municipales (capacidad, base de datos, balanceo)

## Tensiones e ítems abiertos relacionados

- **CP-C02** (RNF-C03 Seguridad vs RNF-C01 / RNF-C11): 2FA y reCAPTCHA en el formulario público agregan fricción y pueden afectar la accesibilidad en el pico
- **CP-C05** (RNF-C01 Picos vs RNF-C02 Reportes): Si reportes e inscripción comparten recursos, uno degrada al otro. Separarlos (CQRS, propuesto en la reunión) cuesta complejidad y consistencia diferida en los reportes

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
