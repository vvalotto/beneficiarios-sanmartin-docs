---
id: HU-17
titulo: "Consultas y reportes"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 8
---

# HU-17 | Consultas y reportes

## Actor y objetivo

Como Asistente, Asistente administrador o Administrador, quiero ejecutar consultas y reportes filtrados con exportación a Excel, para analizar beneficios, inscriptos y disponibilidad.

Reportes simples

Consultar Historial de Beneficios Registrados

Consultar Beneficios Vigentes

Consultar Destinatarios por Beneficio

Preinscripción Por Totales

Asistencias

Asistentes

Reportes complejos

Reporte de Campos Dinámicos

Reporte de Documentos Adjuntos

## Reglas de negocio

- **RN036** — Filtros obligatorios en reportes específicos: 'Campos Dinámicos' y 'Documentos Adjuntos' exigen filtrar al menos por categoría, subcategoría, lugar o beneficio.
- **RN037** — Alcance de visibilidad: El operador visualiza únicamente reportes de sus programas asignados; el Administrador ve la totalidad.
- **RN038** — Restricción por rol: El reporte 'Ejecutado por Cupos' está disponible solo para administradores.

## Excepciones y casos raros

- Los reportes Campos Dinámicos y Documentos Adjuntos, por su complejidad, exigen un filtro mínimo (RN036).

## AS-IS: mantener / cambiar / eliminar

Cambiar: agregar un tablero de control

Cambiar: El reporte de campos dinámicos no permite generar para más de un beneficio. Tiene sentido porque cada beneficio tiene sus propiedades específicas. Pero si el usuario quiere generar todos los beneficios de un área tiene que generar “n” veces. Propuesta: que seleccione varios beneficios y el sistema genere una planilla por cada uno. También puede ser que genere la grilla con los campos no específicos y con un botón “Ver detalle” se puedan ver las propiedades específicas de una fila.

## Problemas o requisitos de calidad

Performance: El reporte de Campos Dinámicos es muy lento.

## Preguntas abiertas

_(sin completar en el original)_
