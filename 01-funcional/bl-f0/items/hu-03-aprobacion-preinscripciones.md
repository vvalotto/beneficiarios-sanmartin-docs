---
id: HU-03
titulo: "Aprobación de Preinscripciones"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 4
---

# HU-03 | Aprobación de Preinscripciones

## Actor y objetivo

Como Asistente, Asistente administrador o Administrador, quiero revisar, corregir y aprobar solicitudes de preinscripción individuales o masivas, para convertirlas en inscripciones definitivas.

## Reglas de negocio

- **RN020** — Filtro de pendientes: Permite visualizar únicamente las solicitudes pendientes de aprobación (y agrega columnas dinámicas al filtrar por beneficio).
- **RN021** — Impacto al aprobar: Crea o actualiza destinatario y relacionados (tutor, padre, madre, autorizado e hijos según programa), genera beneficio definitivo con fecha de hoy y envía email al destinatario.
- **RN022** — Gestión de errores: Las solicitudes fallidas pasan a estado 'Error' con detalle; la acción 'Corregir' asigna automáticamente el primer nivel disponible si el error es por falta de nivel.

## Excepciones y casos raros

El destinatario se inscribió a un beneficio que ya no existe o no existe en las condiciones que se inscribió (sede, horario)

- Las solicitudes en error quedan marcadas (conerror) y el detalle del error se guarda aparte (errorsolicitudinscripcion).
- Aprobación masiva con errores parciales: las fallidas pasan a 'Error' y el resto debería aprobarse.

## AS-IS: mantener / cambiar / eliminar

Cambiar: asignación automáticamente el primer nivel disponible si el error es por falta de nivel, definir un criterio más apropiado ej.: que el horario sea más cercano al solicitado.

## Problemas o requisitos de calidad

Debe soportar grandes volúmenes / picos de demanda. Ej.: colonia de vacaciones en verano. En esas situaciones actualmente funciona lento.

## Preguntas abiertas

_(sin completar en el original)_
