# Beneficiarios San Martín – Activos del proyecto

Repositorio de documentación del proyecto de reingeniería del sistema de Beneficiarios del Municipio de San Martín (equipo UNSAM).
Acá se guardan los activos que el equipo va generando, en Markdown, versionados desde el primer día.

**Para empezar:** la [propuesta de trabajo](gestion/2026-12-24_propuesta-de-trabajo.md) resume el enfoque y enlaza los documentos de cada etapa.

## Estructura

| Carpeta | Fase | Qué guarda |
|---|---|---|
| `00-contexto/` | Transversal | Resúmenes de reuniones de relevamiento, documentación heredada, inventario del sistema actual |
| `01-funcional/` | Fase 1 | Documento funcional consolidado, historias de usuario, reglas de negocio, glosario |
| `02-atributos-calidad/` | Fase 2 | Atributos de calidad y requerimientos no funcionales (escenarios medibles) |
| `03-arquitectura/` | Fase 3 | Arquitectura de referencia, diagramas y `adr/` (registros de decisiones) |
| `04-construccion/` | Fase 4 | Pipeline de construcción asistida por IA: especificaciones, planes y evidencia de verificación |
| `gestion/plan-cm/` | Gestión | Plan de Gestión de Configuración (baselines, ítems de configuración, control de cambios) |
| `gestion/minutas/` | Gestión | Minutas de reuniones de seguimiento |
| `gestion/decisiones/` | Gestión | Registro de decisiones del proyecto (alcance, prioridades, acuerdos) |

## Convenciones

- **Formato:** Markdown. Diagramas en Mermaid dentro del mismo archivo.
- **Nombres:** minúsculas, palabras separadas por guiones. Documentos fechados con prefijo `AAAA-MM-DD_`.
- **Versiones:** el historial lo lleva Git. Las líneas base se marcan con tags (por ejemplo `bl-funcional-v1.0`), según lo que defina el Plan de CM.
- **Cambios:** por rama y pull request, con al menos una revisión antes de integrar a `main`.

## Estado

| Fase | Estado |
|---|---|
| 0. Contexto | En curso: resumen de la reunión del 03/12/2026 |
| 1. Funcional | En curso: borrador de historias de usuario (Pablo) |
| 2. Atributos de calidad | Pendiente |
| 3. Arquitectura | Pendiente |
| 4. Construcción | Pendiente |
| Plan de CM | En elaboración |
