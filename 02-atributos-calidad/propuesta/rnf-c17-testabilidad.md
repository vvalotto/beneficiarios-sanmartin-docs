---
id: RNF-C17
atributo: Testabilidad
iso_25010_2023: Mantenibilidad (capacidad de ser probado)
clasificacion_propuesta: Importante
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C17 — Testabilidad

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Se puede verificar de forma automática que las reglas y los contratos siguen igual después de cada cambio.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Importante** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Importante:** No sale de BL-F0 sino de la Base Operativa: la construcción asistida por IA se apoya en tests y tests de contrato. Para el método es casi una condición; para el usuario final no se ve.
- **Por qué impacto Alto:** Obliga a separar las reglas de la infraestructura y a poder simular las integraciones. Es difícil de conseguir si no se prevé desde el diseño.

## Evidencia

- Análisis: Base Operativa §5 y §7 (construcción con /implement-us, tests de contrato para el legado).
- BL-F0 tiene 91 reglas de negocio (RN001–RN091) que habría que poder verificar.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B24 — Verificar una regla después de un cambio

- **Origen:** Interpretado. Propuesta nuestra a partir de la Base Operativa.
- **Aplica a:** Reglas RN001–RN091
- **Fuente del estímulo:** Desarrollador o agente de IA del pipeline
- **Estímulo:** Modifica el código que implementa reglas de duplicados (RN009–RN013)
- **Artefacto:** Alta de destinatario
- **Entorno:** Construcción, antes de integrar el cambio
- **Respuesta:** Los tests automáticos detectan si alguna de esas reglas cambió de comportamiento
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: Sin pregunta de negocio directa. ¿Qué reglas, si se rompen, generan más reclamos?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué tests hay hoy en el sistema actual? ¿Se puede levantar el sistema sin las integraciones reales?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D15** — Tests automáticos existentes en el sistema actual y su cobertura

## Tensiones e ítems abiertos relacionados

- Ninguno.

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
