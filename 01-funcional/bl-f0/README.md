# BL-F0 — Relevamiento funcional AS-IS

> Estado documental: borrador · Validación: pendiente · Versión: 0.1 (sin tag)
> Origen: `Resumen_Historias_Usuario.docx`, enviado por Pablo Villanueva el 18/12/2026, convertido a Markdown el 22/12/2026
> Marco: [Base Operativa del Proyecto](../../gestion/plan-cm/2026-12-11_base-operativa-proyecto.md), fase 1a y §4

## Qué es y qué no es

BL-F0 es la foto aprobada de **lo que hace hoy el sistema**. No es la especificación de lo que se va a construir: eso es BL-F1 (TO-BE). No bloquea el avance; sirve para no perder reglas en la reingeniería, saber qué contratos preservar y comparar en las pruebas de migración.

## Reglas de esta baseline

- **Conversión fiel.** El texto de cada ficha es el del original. Lo que parece inconsistente o incompleto no se corrige acá: se anota en [observaciones.md](observaciones.md) para que lo resuelvan Pablo y los expertos funcionales.
- **IDs del original.** Se mantienen `HU-xx` y `RNxxx`. Las historias del TO-BE usarán otro prefijo (`US-x.y.z`) para no mezclar relevamiento con especificación.
- **Fuente única.** Los `.md` de este directorio son la fuente. El documento consolidado se genera con [`scripts/generar-consolidado-bl-f0.sh`](../../scripts/generar-consolidado-bl-f0.sh) y no se edita a mano.
- **Cierre.** Con la validación de Pablo y de Laura y/o Mariela, el estado pasa a `vigente` y se etiqueta `bl-f0-v1.0` (esquema de tags: supuesto S4 de la Base Operativa).

## Contenido

| Archivo | Qué contiene |
|---|---|
| [glosario.md](glosario.md) | 12 términos |
| [servicios-expuestos.md](servicios-expuestos.md) | 2 servicios que no se pueden romper |
| [integraciones.md](integraciones.md) | 5 integraciones que consume |
| [mejoras-generales.md](mejoras-generales.md) | Ideas de cambio transversales |
| [observaciones.md](observaciones.md) | Pendientes para cerrar la baseline |
| `items/` | 32 fichas, una por ítem (91 reglas RN) |

## Índice de fichas (orden del documento original)

"Campos completos" cuenta los 5 campos después de Actor y objetivo: reglas, excepciones, mantener/cambiar/eliminar, calidad y preguntas.

| # | ID | Título | Plataforma | Reglas | Campos completos |
|---|---|---|---|---|---|
| 1 | [HU-30](items/hu-30-gestion-busqueda-destinatarios.md) | Gestión y búsqueda de Destinatarios | Web | 4 | 3 de 5 |
| 2 | [HU-01](items/hu-01-alta-destinatario-persona-establecimiento.md) | Alta de Destinatario (Persona o Establecimiento) | Web | 9 | 4 de 5 |
| 3 | [HU-02](items/hu-02-registrar-beneficio-destinatario.md) | Registrar un Beneficio a un Destinatario | Web | 6 | 2 de 5 |
| 4 | [HU-03](items/hu-03-aprobacion-preinscripciones.md) | Aprobación de Preinscripciones | Web | 3 | 4 de 5 |
| 5 | [HU-29](items/hu-29-rechazo-preinscripciones.md) | Rechazo de Preinscripciones | Web | 3 | 2 de 5 |
| 6 | [HU-04](items/hu-04-alta-configuracion-beneficio.md) | Alta y Configuración de un Beneficio | Web | 7 | 4 de 5 |
| 7 | [HU-05](items/hu-05-seguimiento-metas-presupuesto.md) | Seguimiento de Metas y Presupuesto | Web | 3 | 2 de 5 |
| 8 | [HU-17](items/hu-17-consultas-reportes.md) | Consultas y reportes | Web | 3 | 4 de 5 |
| 9 | [HU-18](items/hu-18-gestion-usuarios-backoffice.md) | Gestión de usuarios del backoffice | Web | 2 | 4 de 5 |
| 10 | [HU-19](items/hu-19-gestion-usuarios-app.md) | Gestión de usuarios de la app | Web | 3 | 1 de 5 |
| 11 | [HU-20](items/hu-20-gestion-roles-alcance-programa.md) | Gestión de roles y alcance por programa | Web | 3 | 1 de 5 |
| 12 | [HU-21](items/hu-21-gestion-listas-catalogos.md) | Gestión de listas (catálogos) | Web | 1 | 1 de 5 |
| 13 | [HU-22.1](items/hu-22-1-importacion-masiva-destinatarios-csv.md) | Importación masiva de destinatarios por CSV | Web | 2 | 2 de 5 |
| 14 | [HU-22.2](items/hu-22-2-importacion-masiva-metas-objetos-gasto.md) | Importación masiva de metas, objetos del gasto, finalidad/función y oficinas desde Major | Web | 1 | 3 de 5 |
| 15 | [HU-22.3](items/hu-22-3-importacion-masiva-sedes-guia-tramites.md) | Importación masiva de sedes desde Guía de Trámites | Web | 1 | 2 de 5 |
| 16 | [HU-23](items/hu-23-parametros-generales-integraciones.md) | Parámetros generales e integraciones | Web | 1 | 2 de 5 |
| 17 | [HU-24](items/hu-24-gestion-envio-notificaciones-push-usuarios.md) | Gestión y envío de notificaciones push a usuarios | Web | 4 | 1 de 5 |
| 18 | [HU-25](items/hu-25-consultar-auditoria.md) | Consultar auditoría | Web | 1 | 3 de 5 |
| 19 | [HU-26](items/hu-26-habilitar-configurar-beneficio-app-movil.md) | Habilitar y configurar un beneficio para la app móvil | Web | 3 | 2 de 5 |
| 20 | [HU-28](items/hu-28-listados-reportes-aplicacion-movil.md) | Listados y reportes de la aplicación móvil | Web | 2 | 1 de 5 |
| 21 | [HU-06](items/hu-06-registro-asistencia.md) | Registro de Asistencia | Aplicación móvil | 3 | 3 de 5 |
| 22 | [HU-15](items/hu-15-consultar-beneficios-asignados-actividades.md) | Consultar beneficios asignados y sus actividades | Aplicación móvil | 2 | 1 de 5 |
| 23 | [HU-16](items/hu-16-ver-detalle-actividad-inscriptos.md) | Ver detalle de actividad e inscriptos | Aplicación móvil | 1 | 2 de 5 |
| 24 | [HU-07](items/hu-07-preinscripcion-inscripcion-beneficio-formulario-web.md) | Preinscripción/inscripción a un beneficio desde formulario web | Formulario web público | 5 | 4 de 5 |
| 25 | [HU-08](items/hu-08-registro-ingreso-aplicacion-movil.md) | Registro e ingreso a la aplicación móvil | Aplicación móvil | 3 | 1 de 5 |
| 26 | [HU-09](items/hu-09-consultar-beneficios-disponibles-otorgados.md) | Consultar beneficios disponibles y otorgados | Aplicación móvil | 1 | 1 de 5 |
| 27 | [HU-10](items/hu-10-preinscribirse-inscribirse-beneficio-app.md) | Preinscribirse o inscribirse a un beneficio desde la app | Aplicación móvil | 4 | 2 de 5 |
| 28 | [HU-11](items/hu-11-acreditar-identidad-mediante-codigo-qr.md) | Acreditar identidad mediante código QR | Aplicación móvil | 1 | 2 de 5 |
| 29 | [HU-12](items/hu-12-consultar-actividades-registrar-intencion-asistencia.md) | Consultar actividades y registrar intención de asistencia | Aplicación móvil | 1 | 1 de 5 |
| 30 | [HU-13](items/hu-13-recibir-consultar-notificaciones.md) | Recibir y consultar notificaciones | Aplicación móvil | 2 | 1 de 5 |
| 31 | [HU-14](items/hu-14-gestionar-perfil-dar-baja-cuenta.md) | Gestionar perfil y dar de baja la cuenta | Aplicación móvil | 1 | 2 de 5 |
| 32 | [HU-31](items/hu-31-inicio-sesion-backend.md) | Inicio de sesión en el backend | Web | 5 | 3 de 5 |
