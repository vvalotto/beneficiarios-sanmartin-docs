---
id: RNF-C04
atributo: Privacidad y protección de datos personales
iso_25010_2023: Seguridad (confidencialidad)
clasificacion_propuesta: Crítico
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Medio
impacto_arquitectura_confirmado: ""
candidato_driver: A evaluar
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C04 — Privacidad y protección de datos personales

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Los datos personales de destinatarios, menores y tutores solo se muestran o se exportan a quien corresponde.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Crítico** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Medio** | _(a completar por el arquitecto)_ |
| Candidato a driver | **A evaluar** | _(se deriva de los dos anteriores)_ |

- **Por qué Crítico:** El sistema guarda documento, domicilio, geolocalización y datos de menores de 18 (RN007, RN031). HU-01 nombra la protección de datos personales y RN069 expone datos de terceros en el formulario público (OBS-16).
- **Por qué impacto Medio:** Se resuelve con controles de acceso, minimización de datos y verificación de identidad sin cambiar la estructura global. Sube a Alto si la norma aplicable (IA-03) exige cifrado, localización de datos o anonimización de los reportes.

## Evidencia

- HU-01: "Protección de datos personales."
- HU-07, RN069: al ingresar un documento existente, el formulario público precarga datos personales y domicilio (OBS-16 de BL-F0).
- RN031: copia de mail al tutor si el destinatario es menor de 18.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B05 — Consulta de datos de un tercero en el formulario público

- **Origen:** Rescatado. HU-07, RN069, OBS-16. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-07 (RN069)
- **Fuente del estímulo:** Cualquier persona que usa el formulario web público
- **Estímulo:** Ingresa el tipo y número de documento de otra persona
- **Artefacto:** Formulario web público
- **Entorno:** Operación normal
- **Respuesta:** **No definido.** Hoy precarga datos personales y domicilio (RN069); la respuesta deseada la tienen que definir el PO y quien corresponda en la Muni
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Qué datos de una persona existente puede ver quien completa el formulario?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué mecanismo de verificación de identidad está disponible (por ejemplo Autenticar)?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B12 — Exportación de un reporte con datos personales

- **Origen:** Interpretado. Se desprende de HU-17 (exportación a Excel) y de HU-01 (protección de datos). BL-F0 no dice nada sobre controles de exportación.
- **Aplica a:** HU-17
- **Fuente del estímulo:** Operador con acceso al beneficio
- **Estímulo:** Exporta a Excel un reporte que incluye documento, domicilio o datos de menores
- **Artefacto:** Consultas y reportes, exportación
- **Entorno:** Operación normal
- **Respuesta:** **No definido.** Opciones a discutir: exportar solo lo necesario, registrar quién exportó qué, o pedir un permiso específico
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Quién necesita exportar datos personales y para qué? ¿Alguna vez una planilla exportada terminó donde no debía?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿La exportación queda registrada hoy en la auditoría (HU-25)?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D7** — Último informe de pentest y requisitos de desarrollo seguro de la Muni

## Tensiones e ítems abiertos relacionados

- **CP-C01** (RNF-C04 Privacidad vs RNF-C10 Usabilidad): No precargar datos por DNI (RN069) hace más larga la carga para el vecino que ya está registrado
- **IA-03** (Normas aplicables): Qué norma de datos personales u otra aplica y qué exige concretamente

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
