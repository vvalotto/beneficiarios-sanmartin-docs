---
id: HU-24
titulo: "Gestión y envío de notificaciones push a usuarios"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 17
---

# HU-24 | Gestión y envío de notificaciones push a usuarios

## Actor y objetivo

Como Administrador, quiero enviar notificaciones push segmentadas y consultar su historial, para comunicar avisos sobre beneficios y actividades.

## Reglas de negocio

- **RN053** — Canal exclusivo: Las notificaciones son exclusivamente push.
- **RN054** — Vigencia en nivel beneficio: Para envíos por beneficio, evalúa la vigencia al momento exacto del envío, excluyendo beneficios vencidos o pendientes.
- **RN055** — Jerarquía en nivel actividad: El selector de actividades depende obligatoriamente de la selección previa de un beneficio (cascada).
- **RN056** — Inmutabilidad del historial: Las notificaciones enviadas son de solo lectura; no pueden editarse ni eliminarse una vez enviadas.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

_(sin completar en el original)_

## Preguntas abiertas

_(sin completar en el original)_
