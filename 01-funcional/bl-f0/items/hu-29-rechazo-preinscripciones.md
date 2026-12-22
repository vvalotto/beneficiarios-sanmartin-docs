---
id: HU-29
titulo: "Rechazo de Preinscripciones"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 5
---

# HU-29 | Rechazo de Preinscripciones

## Actor y objetivo

Como Asistente, Asistente administrador o Administrador, quiero rechazar solicitudes de preinscripción individuales o masivas, para depurar la bandeja de pendientes sin generar registros ni notificaciones.

## Reglas de negocio

- **RN023** — Notificación al solicitante: El rechazo es una acción exclusivamente interna; no envía email ni notificación al solicitante bajo ninguna circunstancia.
- **RN024** — Impacto en base de datos: No crea ni modifica registros en las tablas definitivas de personas, relacionados ni beneficios; solo cambia el estado de la solicitud a Rechazada con auditoría.
- **RN025** — Rechazo en estado Error: Permite rechazar directamente solicitudes marcadas con 'Error' sin exigir su corrección previa.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

_(sin completar en el original)_

## Preguntas abiertas

¿Tiene que enviar un correo electrónico al solicitante informando el rechazo?

Hoy los rechazos se implementan mediante una fecha de baja ¿es más eficiente un campo estado?
