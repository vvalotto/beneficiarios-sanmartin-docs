---
id: HU-18
titulo: "Gestión de usuarios del backoffice"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 9
---

# HU-18 | Gestión de usuarios del backoffice

## Actor y objetivo

Como Administrador, quiero crear y administrar cuentas, datos y roles de los usuarios del backoffice, para controlar el acceso y los permisos del sistema.

## Reglas de negocio

- **RN039** — Sin auto-registro: No existe auto-registro en el backoffice; todas las cuentas deben ser creadas por un Administrador.
- **RN040** — Baja lógica: Los usuarios no se eliminan físicamente, se deshabilitan para impedir su ingreso conservando el historial de auditoría.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

Cambiar: un coordinador necesita un usuario de aplicación móvil y otro de backend, debería ser un único usuario con permisos para acceder a aplicación móvil, backend o ambos.

Cambiar: Hoy los roles los definen a nivel beneficio (Ej: R_NATATORIO) para que los usuarios con ese rol solo vean ese beneficio. Entonces hay más de 1000 roles similares (con distinto beneficio)

## Problemas o requisitos de calidad

Complejidad para crear y asignar roles

La autenticación es contra la base propia.

## Preguntas abiertas

¿A qué nivel deberían ser los permisos por rol? Ej.: programa, oficina
