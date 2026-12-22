---
id: HU-07
titulo: "Preinscripción/inscripción a un beneficio desde formulario web"
plataforma: Formulario web público
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 24
---

# HU-07 | Preinscripción/inscripción a un beneficio desde formulario web

## Actor y objetivo

Como Ciudadano / Beneficiario, quiero completar y enviar online la preinscripción a un beneficio mediante un formulario público, para evitar trámites presenciales.

## Reglas de negocio

- **RN069** — Autocompletado por documento: Al ingresar Tipo y Nro. de documento, busca en el backend y precarga datos personales y domicilio si ya existe.
- **RN070** — Si el beneficio lo tiene configurada la validación de mayoría de edad (Tutor): Calcula la edad desde la fecha de nacimiento; si es menor de 18 años exige como obligatorio un tutor.
- **RN071** — Carga de domicilio: Permite elegir entre selección por Barrio o búsqueda/pin interactivo en Google Maps (más piso, depto y observaciones opcionales).
- **RN072** — Notificación: envía email de confirmación solo si el beneficio está vigente y tiene activo el envío de mails.
- **RN091** — Comprobante de inscripción: al finalizar la preinscripción/inscripción, el ciudadano obtiene un comprobante de inscripción con la posibilidad de descargarlo en PDF.

## Excepciones y casos raros

Persona ya preinscripta o con cupo completo: no se permite completar el formulario.

## AS-IS: mantener / cambiar / eliminar

Cambiar: Poder guardar beneficios en borrador. El alta es larga, se pretende poder generarla en etapas.

Cambiar: Incluir una declaración jurada / aceptación de políticas.

## Problemas o requisitos de calidad

Integración con API de Google Maps

Integración con Autenticar municipal

Soportar alta concurrencia

Stress: Soportar alto volumen (en momentos picos)

## Preguntas abiertas

_(sin completar en el original)_
