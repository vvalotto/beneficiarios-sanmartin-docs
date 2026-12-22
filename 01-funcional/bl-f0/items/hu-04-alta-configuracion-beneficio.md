---
id: HU-04
titulo: "Alta y Configuración de un Beneficio"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 6
---

# HU-04 | Alta y Configuración de un Beneficio

## Actor y objetivo

Como Administrador o Asistente administrador, quiero definir y configurar integralmente un programa o beneficio (datos, controles, roles, niveles, sedes, propiedades y adjuntos) y gestionar su ciclo de vida.

## Reglas de negocio

- **RN026** — Orden y atomicidad: Se carga en 6 secciones encadenadas y nada se persiste hasta el Guardar final.
    - Carga datos familiares
    - Carga datos adicionales
    - Muestra bloque sede-horario
    - Ubicación abierta
    - Periodo de control
    - Habilitado aplicación mobile
    - Para público general
    - Registro intención de asistencia
    - Configuración de propiedades específicas y tipos documentos adjuntos.
- **RN027** — Modalidades y URL: Soporta modalidad Solicitud, Inscripción o Preinscripción; al guardar expone la URL del formulario web de preinscripción.
- **RN028** — Roles obligatorios: Requiere asignar al menos un rol para definir qué operadores visualizan el beneficio y sus inscriptos.
- **RN029** — Vigencias anidadas: Exige al menos un nivel y una o más sedes por nivel; las vigencias de cada sede deben estar contenidas en la vigencia del beneficio.
- **RN030** — Control por cupo y tipo de control: Bloquea registros al alcanzar cupo sede/horario y evita doble registro anual según criterio elegido.
- **RN031** — Edades y mails: Valida rango de edad; con 'Enviar Mail' tildado y beneficio vigente envía mail en preinscripción y registro (incluyendo copia al tutor si es menor de 18 años).
- **RN032** — Clonar / Cerrar / Eliminar: Clonar crea '<Nombre> - Copia' con vigencia hoy-hoy; Eliminar es definitivo solo si no tiene registros (borra preinscripciones); si posee registros, solo permite cerrar vigencia.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

Cambiar: mejorar el encadenamiento de pasos de la definición de beneficio, estructurarlo en secciones, hacer un asistente o un indicador de progreso. Al usuario le resulta complejo identificar qué está llenando y para qué (qué impacto tendrá)

Eliminar: la modalidad Solicitud no se utiliza.

## Problemas o requisitos de calidad

Complejidad alta: más de 40 campos en el beneficio, más niveles, sedes, roles, propiedades específicas y adjuntos.

Cada programa nuevo exige además crear su rol R_ aparte (HU-20).

## Preguntas abiertas

Pensando en un generador de reglas / validaciones sobre beneficios (ej.: que lo pueda solicitar determinado género, determinada zona geográfica) ¿cómo implementar ese generador / motor y sobre qué entidades y atributos se pueden definir esas validaciones?
