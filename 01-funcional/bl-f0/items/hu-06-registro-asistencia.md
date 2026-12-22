---
id: HU-06
titulo: "Registro de Asistencia"
plataforma: Aplicación móvil
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 21
---

# HU-06 | Registro de Asistencia

## Actor y objetivo

Como Coordinador, quiero registrar en la app móvil la asistencia de personas inscriptas y no inscriptas (con cupo) mediante selección manual, QR, código de barras o DNI.

## Reglas de negocio

- **RN063** — Vías de identificación: Admite selección manual en listado, escaneo de QR de identidad, lectura de código de barras del documento o ingreso manual de DNI.
- **RN064** — Control de cupo para no inscriptos: Solo se permite registrar asistentes fuera del padrón si existe cupo remanente; con cupo completo se bloquea el ingreso.
- **RN065** — Impacto diferenciado: Para inscriptos registra asistencia y consumo; para no inscriptos (con cupo) descuenta cupo y guarda tipo/nro de documento en el backend.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

Sincronización online y offline

## Preguntas abiertas

Está pendiente cómo completar los datos de quienes registran asistencia pero no están inscriptos.
