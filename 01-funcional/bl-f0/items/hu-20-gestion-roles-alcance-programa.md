---
id: HU-20
titulo: "Gestión de roles y alcance por programa"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 11
---

# HU-20 | Gestión de roles y alcance por programa

## Actor y objetivo

Como Administrador, quiero administrar perfiles base y roles de alcance por programa/sede, para controlar qué operaciones y datos accede cada usuario.

## Reglas de negocio

- **RN044** — Granularidad de roles R_: Cada programa (y cada sede, cuando aplica) requiere su propio rol con prefijo 'R_' (copiando permisos de ROL_ASISTENTE), alcanzando aprox. 1.361 roles. El Asistente administrador (ROL_ASIST_ADMIN): tiene los permisos del asistente y además gestiona prestaciones. No accede a los menús de Gestión de listas ni de Configuración.
- **RN045** — Roles especiales: Existen además los roles ROL_OPERADOR, ROL_NOTIFICACION, ROL_MONITORING, ROL_DEBUG y ROL_UNSAM1.
- **RN046** — Efecto de alcance: Los operadores solo visualizan beneficios y preinscripciones de los programas vinculados a sus roles asignados; el Administrador ve todo.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

_(sin completar en el original)_

## Preguntas abiertas

_(sin completar en el original)_
