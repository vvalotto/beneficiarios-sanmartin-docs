---
id: HU-01
titulo: "Alta de Destinatario (Persona o Establecimiento)"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 2
---

# HU-01 | Alta de Destinatario (Persona o Establecimiento)

## Actor y objetivo

Como Asistente, Asistente administrador o Administrador, quiero registrar un nuevo destinatario (persona física o establecimiento), para habilitarlo a recibir beneficios.

## Reglas de negocio

- **RN005** — Inmutabilidad de clase: Una vez guardado el registro, el campo Clase (Persona/Establecimiento) queda bloqueado y no puede editarse.
- **RN006** — Consulta automática al padrón: Al ingresar documento de Persona (onBlur), consulta el servicio web municipal para autocompletar Nombre, Apellido y Género (con carga manual de contingencia si falla).
- **RN007** — Geolocalización obligatoria solo para Persona (barrio/asentamiento, latitud y longitud); se omite para Establecimiento.
- **RN008** — Atomicidad transaccional: Ningún dato, relación, documento o beneficio se persiste hasta presionar Guardar y superar validaciones.
- **RN009** — Duplicado DNI < 10.000.000: Rechaza el alta si ya existe una persona con el mismo número de DNI y el mismo género.
- **RN010** — Duplicado DNI ≥ 10.000.000: Rechaza el alta si ya existe una persona con el mismo número de DNI (sin importar el género).
- **RN011** — Duplicado otro tipo de doc.: Rechaza si existe la misma combinación de Tipo y Número de documento.
- **RN012** — Duplicado sin documento: Rechaza si existe un registro con el mismo Nombre, Apellido y Fecha de nacimiento.
- **RN013** — Duplicado Establecimiento: Rechaza si ya existe un establecimiento con la misma Razón Social.

## Excepciones y casos raros

- Si el servicio de padrón no responde, el alta continúa con carga manual de Nombre, Apellido y Género (RN006). Se reacciona en base a un formato específico del padrón.
- Si es un destinatario dado de baja lógica bloquea un alta nueva con el mismo tipo y número de documento.

## AS-IS: mantener / cambiar / eliminar

- Cambiar: autoguardado de borrador, hoy nada se persiste hasta Guardar (RN008). Evaluar técnicamente su viabilidad.
- Cambiar: que deshabilite el campo numerodocumento si se elige alguno de los tipos no posee, desconocido y en trámite.

## Problemas o requisitos de calidad

Los archivos almacenados en la base de datos hacen que sea una base muy grande.

Protección de datos personales.

## Preguntas abiertas

_(sin completar en el original)_
