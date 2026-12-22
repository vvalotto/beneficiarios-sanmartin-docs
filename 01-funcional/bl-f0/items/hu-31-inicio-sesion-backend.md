---
id: HU-31
titulo: "Inicio de sesión en el backend"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 32
---

# HU-31 | Inicio de sesión en el backend

## Actor y objetivo

Como Asistente, Asistente administrador o Administrador, quiero iniciar sesión en el sistema web con mis credenciales, para acceder a las funcionalidades y datos correspondientes a mis roles asignados.

## Reglas de negocio

- **RN086** — Autenticación propia: El inicio de sesión valida las credenciales contra la base de datos propia del sistema.
- **RN087** — Sin auto-registro: No existe opción de registro desde la pantalla de login; todas las cuentas deben ser creadas previamente por un Administrador (ver HU-18 / RN039).
- **RN088** — Bloqueo de usuarios dados de baja: Los usuarios deshabilitados mediante baja lógica tienen el ingreso impedido, conservando su historial de auditoría (ver HU-18 / RN040).
- **RN089** — Carga de alcance según rol: Una vez autenticado, el sistema habilita los menús, acciones y visibilidad de programas/beneficios según los roles asignados al usuario (ROL_ADMIN, ROL_ASIST_ADMIN, ROL_ASISTENTE, roles R_ y roles especiales) (ver HU-20).
- **RN090** — Recuperación de contraseña y cierre de sesión: El usuario debe poder cerrar sesión de forma segura y gestionar el restablecimiento de su clave de acceso.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

- Cambiar: Reemplazar o complementar la autenticación propia por un estándar (Gmail / social login) e incorporar doble factor de autenticación (2FA).
- Cambiar: Unificar el acceso para que un coordinador no necesite un usuario para la aplicación móvil y otro distinto para el backend, sino un único usuario con permisos para acceder a la app móvil, al backend o a ambos.

## Problemas o requisitos de calidad

- Actualmente la autenticación se realiza contra la base de datos propia.
- Seguridad en el manejo de sesiones y contraseñas.
- Seguridad: bloqueo tras 3 intentos por 2 minutos, reCAPTCHA, tiempo de sesión de sesión

## Preguntas abiertas

_(sin completar en el original)_
