---
id: HU-10
titulo: "Preinscribirse o inscribirse a un beneficio desde la app"
plataforma: Aplicación móvil
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 27
---

# HU-10 | Preinscribirse o inscribirse a un beneficio desde la app

## Actor y objetivo

Como Usuario de la app (Beneficiario), quiero solicitar preinscripción o inscripción directa a un beneficio vigente desde la aplicación móvil.

## Reglas de negocio

- **RN077** — Control de cupo: No se permiten nuevas preinscripciones ni inscripciones si el beneficio alcanzó su cupo máximo.
- **RN078** — Control de doble registro: Un mismo beneficiario no puede preinscribirse ni inscribirse más de una vez al mismo beneficio.
- **RN079** — Derivación a web por propiedades específicas: Si el beneficio posee propiedades específicas configuradas, bloquea el trámite en la app e indica completarlo en el formulario web.
- **RN080** — Notificaciones según modalidad: En preinscripción envía confirmación por mail (si aplica); en inscripción directa envía mail con código QR de identidad.

## Excepciones y casos raros

- Beneficios con propiedades específicas: se deriva al formulario web (RN079).

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

_(sin completar en el original)_

## Preguntas abiertas

_(sin completar en el original)_
