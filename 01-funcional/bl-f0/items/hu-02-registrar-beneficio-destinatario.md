---
id: HU-02
titulo: "Registrar un Beneficio a un Destinatario"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 3
---

# HU-02 | Registrar un Beneficio a un Destinatario

## Actor y objetivo

Como Asistente (según programas asignados), Asistente administrador o Administrador, quiero asignar formalmente un beneficio concreto (nivel, sede y horario) a un destinatario existente dentro de su vigencia y cupo.

## Reglas de negocio

- **RN014** — Fijación inicial: Al guardar, el beneficio, nivel y sede quedan fijados de una sola vez y no pueden modificarse.
- **RN015** — Lista de beneficios filtrada: Oculta beneficios que el destinatario ya tenga registrados o preinscriptos en el año en curso.
- **RN016** — Control por cupo: Si la combinación de sede y horario alcanzó su cupo máximo, impide el registro.
- **RN017** — Control de doble registro anual: Evita duplicidad anual aplicando la regla configurada (por beneficio, nivel, lugar u horario).
- **RN018** — Alcance por programa (Asistente): El rol Asistente solo puede operar sobre beneficios de sus programas asignados.
- **RN019** — Notificación: Al confirmar el registro exitoso, envía un correo electrónico de confirmación al destinatario. El mail de confirmación se envía solo si el beneficio tiene 'Enviar Mail' tildado.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

_(sin completar en el original)_

## Preguntas abiertas

¿Aporta a la solución incorporar el atributo número de trámite / gestión?
