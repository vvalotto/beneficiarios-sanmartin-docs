# Propuesta de trabajo — Reingeniería de Beneficiarios

> Fecha: 2026-12-24 · Autor: Víctor Valotto · Estado: borrador para el equipo
>
> **Documento de entrada.** Empezá por acá: resume la propuesta y enlaza los documentos de cada etapa.

## La propuesta en una página

Proponemos encarar la reingeniería de Beneficiarios con un método ya probado y con evidencia propia antes de construir en serio. Este documento es la puerta de entrada: resume la propuesta y enlaza los documentos de trabajo, para recorrerlos antes de la reunión.

La propuesta tiene tres piezas que funcionan juntas:

- **El método IEDD:** el trabajo avanza por capas (dominio, arquitectura, modelo, especificación, implementación). Entre capa y capa, una persona aprueba lo producido antes de seguir.
- **La construcción asistida por IA** con `/implement-us`: cada historia pasa de la especificación al código y las pruebas con IA, con aprobaciones humanas en el camino. Ya tiene su versión para Java, el [kit claude-dev-kit-java](https://github.com/vvalotto/claude-dev-kit-java).
- **Los controles de calidad automáticos:** lo que no cumple las reglas de arquitectura, cobertura y complejidad no avanza. También tienen su versión para Java.

El sistema se piensa con **Diseño Guiado por el Dominio (DDD)**: se divide en contextos acotados que sirven tanto para modularizar como para organizar el equipo. Antes de la construcción real, proponemos un **piloto constructivo** en un solo contexto, completo, para ajustar el método con datos propios. El kit Java se probó en proyectos de ejemplo; el piloto lo prueba en un proyecto real y con un equipo.

Todo lo que sigue es **borrador para discutir**. Nada está cerrado hasta que el equipo lo apruebe.

**Cómo leerlo.** Si hay poco tiempo, alcanza con la Base Operativa, la propuesta del piloto y la propuesta de arquitectura. El resto es material de detalle para cada etapa.

## Recorrido por los documentos

Todos los documentos están en el repositorio del proyecto, en la rama `main`. Están ordenados en el mismo orden en que avanza el trabajo.

### 1. Cómo trabajamos

| Documento | Qué encontrás | Estado |
| --- | --- | --- |
| [Base Operativa del Proyecto (v0.4)](../gestion/plan-cm/2026-12-11_base-operativa-proyecto.md) | Fases y líneas base, quién aprueba cada etapa, los ciclos por contexto, iteración y especificación, las herramientas para Java, y la política de uso de IA | Borrador para acordar |
| [Anexo: proyectos de referencia](../gestion/plan-cm/2026-12-11_anexo-referencias-cognion-ataraxiadive.md) | De dónde sale el método: dos proyectos donde ya se aplicó | Referencia |
| [Resumen de la reunión inicial (03/12)](../00-contexto/2026-12-03_resumen-reunion-inicial.md) | Punto de partida: equipo, sistema actual, problemas y fases acordadas | Cerrado |

### 2. Descubrimiento del dominio y funcionales

El punto de partida es el relevamiento que hizo Pablo. Lo convertimos en una línea base del sistema actual (BL-F0), que sirve para preguntar mejor en la entrevista con Laura y Mariela. El dominio se descubre con las expertas, no solo desde los documentos.

| Documento | Qué encontrás | Estado |
| --- | --- | --- |
| [Línea base funcional AS-IS (BL-F0)](../01-funcional/bl-f0/README.md) | Las 32 fichas del sistema actual, glosario, integraciones, servicios expuestos y observaciones | Borrador; falta validación de Pablo, Laura y Mariela |
| [Análisis del relevamiento de Pablo](../01-funcional/2026-12-11_analisis-borrador-hu-pablo.md) | Qué está maduro, qué falta y por qué separamos el sistema actual (AS-IS) del futuro (TO-BE) | Referencia |
| [Convocatoria a la entrevista de descubrimiento](../01-funcional/2026-12-22_convocatoria-entrevista-descubrimiento-dominio.md) | Objetivo y dinámica de la entrevista con Laura y Mariela | Fecha a coordinar, primera semana de enero |

### 3. Atributos de calidad

Cómo tiene que comportarse el sistema: picos de uso, seguridad, disponibilidad, integraciones, entre otros. Hay una ficha por atributo, con escenarios y una clasificación propuesta para validar con Marcelo y con quien conozca la arquitectura actual.

| Documento | Qué encontrás | Estado |
| --- | --- | --- |
| [Propuesta de atributos de calidad](../02-atributos-calidad/propuesta/README.md) | Los 17 atributos con su clasificación (crítico, importante, deseable) e impacto en la arquitectura, con link a cada ficha | Propuesta; las medidas quedan abiertas hasta la sesión |
| [Contexto y restricciones](../02-atributos-calidad/propuesta/contexto-y-restricciones.md) | Restricciones de la Muni, tensiones entre atributos y los datos que necesitamos pedir | Propuesta |

### 4. Arquitectura y stack

| Documento | Qué encontrás | Estado |
| --- | --- | --- |
| [Propuesta de arquitectura y stack](../03-arquitectura/2026-12-24_propuesta-arquitectura-stack.md) | Monolito modular con arquitectura hexagonal por contexto, comparación con microservicios, Java frente a Python, y Android, iOS o PWA para la app móvil | Propuesta para discutir |

### 5. Piloto constructivo

| Documento | Qué encontrás | Estado |
| --- | --- | --- |
| [Propuesta del piloto constructivo](../gestion/plan-cm/2026-12-24_propuesta-piloto-constructivo.md) | Los contextos acotados como forma de dividir el sistema y el equipo, el piloto en Destinatarios con su funcionalidad completa (un incremento, con tres iteraciones), qué esperamos aprender y los encuentros propuestos | Propuesta para discutir |

## Qué necesitamos decidir juntos

La idea es que la reunión no sea para presentar los documentos sino para decidir sobre ellos. Estas son las decisiones que proponemos tomar:

1. **El método de trabajo.** ¿Adoptamos la Base Operativa como esquema de trabajo, con sus etapas, sus líneas base y quién aprueba cada una?
2. **Los contextos acotados y el piloto.** ¿Vamos con el piloto en Destinatarios antes de la construcción real? ¿Qué caja de tiempo le damos y quiénes del equipo participan?
3. **La arquitectura y el stack.** ¿Monolito modular con extracción selectiva de servicios, o microservicios desde el inicio? ¿Java o Python?
4. **Los encuentros.** Validar la secuencia propuesta y ponerle fechas:
   - Encuentro 1: descubrimiento del dominio con Laura y Mariela.
   - Encuentro 2: atributos de calidad con Marcelo.
   - Encuentro 3: inicio del piloto.
   - Encuentro 4: Event Storming del contexto Destinatarios.
   - Encuentro 5: validación del modelo y las maquetas.
   - Encuentro 6: retrospectiva del piloto.

**Datos que nos faltan y que la reunión puede destrabar:**

- Qué sistema operativo usa cada integrante del equipo: el kit Java está probado en macOS y Linux, no en Windows.
- Quién conoce la arquitectura del sistema actual, para la sesión de calidad.
- Si la base de datos actual es PostgreSQL.
- Si la Muni ya opera infraestructura de contenedores orquestados, porque eso cambia la discusión sobre microservicios.

Mientras tanto, cualquier comentario sobre los documentos es bienvenido: se pueden dejar en el repositorio o hacérselos llegar a Víctor.
