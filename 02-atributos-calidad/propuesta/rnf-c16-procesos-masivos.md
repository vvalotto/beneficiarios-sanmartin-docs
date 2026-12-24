---
id: RNF-C16
atributo: Procesos masivos
iso_25010_2023: Eficiencia de desempeño (comportamiento temporal)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: No
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C16 — Procesos masivos

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Las importaciones y procesos largos terminan en tiempo razonable, sin bloquear al usuario ni perder datos.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **No** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** Hoy hay tres importaciones que bloquean y exigen no cerrar la ventana (RN033, RN034, RN049–RN051). Se trabaja igual, con incomodidad.
- **Por qué impacto Medio:** Pasar a procesos en segundo plano con estado y reintento es un patrón conocido, pero hay que preverlo en la arquitectura.

## Evidencia

- HU-22.1, RN049: una importación a la vez, sin cerrar la ventana; "Proceso sin vista previa de lo que se va a cargar".
- HU-05, RN033 y RN034: el proceso puede demorar varios minutos y el usuario no debe cerrar la ventana.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B23 — Importación de un CSV grande de destinatarios

- **Origen:** Rescatado. HU-22.1, RN048, RN049.
- **Aplica a:** HU-22.1
- **Fuente del estímulo:** Administrador o Asistente administrador
- **Estímulo:** Importa un CSV grande de destinatarios
- **Artefacto:** Importación masiva de destinatarios
- **Entorno:** Operación normal. Tamaño del archivo: **No definido** (D14)
- **Respuesta:** Muestra una vista previa, procesa en segundo plano y deja un resumen de lo importado y de los errores, aunque el usuario cierre la ventana. Combina RN049 con el pedido de vista previa de HU-22.1; **a confirmar**
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuántas filas tiene una importación grande y cuánto se puede esperar el resultado?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué pasa hoy si el usuario cierra la ventana a mitad del proceso?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D14** — Tamaño típico y máximo de los archivos de importación y cuánto tardan

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
