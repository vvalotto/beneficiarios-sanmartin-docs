# Base Operativa del Proyecto — Reingeniería de Beneficiarios

> Estado documental: borrador v0.4 para revisión (Víctor)
> Fuente de verdad para: cómo trabaja el equipo, desde el relevamiento hasta la construcción con IA
> Anexo: [`2026-12-11_anexo-referencias-cognion-ataraxiadive.md`](2026-12-11_anexo-referencias-cognion-ataraxiadive.md) (comparación de los proyectos de referencia)
> Relacionado: [`01-funcional/2026-12-11_analisis-borrador-hu-pablo.md`](../../01-funcional/2026-12-11_analisis-borrador-hu-pablo.md)
> Propuesta del piloto: [`2026-12-24_propuesta-piloto-constructivo.md`](2026-12-24_propuesta-piloto-constructivo.md)
> Última actualización: 2026-12-31 (v0.4: kit de `/implement-us` para Java ya disponible, controles por ciclo y lo que falta probar)
> Anterior: 2026-12-30 (v0.3: workflow por contexto acotado, Event Storming por contexto, piloto constructivo y tres ciclos: incremento, iteración y especificación)

---

## 1. Qué es esta propuesta y de dónde sale

La propuesta no parte de cero. Es una forma de trabajo **ya aplicada de punta a punta en dos proyectos reales**, AtaraxiaDive y Cognion, que se apoya en tres piezas:

| Pieza | Qué hace | Evidencia en las referencias |
|---|---|---|
| **IEDD**: Ingeniería de Especificaciones con DDD e IA | Ordena el trabajo en cinco capas (Dominio → Arquitectura → Modelo → Especificación → Implementación). Entre capa y capa hay un **gate**: un artefacto que una persona aprueba antes de que la capa siguiente empiece | `docs/iedd/` en ambos repos |
| **`/implement-us`**: construcción asistida por IA | Toma una historia especificada y la lleva a código en 10 fases (validación, BDD, plan, implementación, tests unitarios, tests de integración, validación BDD, controles, documentación, reporte). **Una persona aprueba** los escenarios BDD, el plan y la documentación | Cognion: 21 baselines, v1.2.1, 3.605 tests, cobertura 97,5 %. Versión Java: [claude-dev-kit-java](https://github.com/vvalotto/claude-dev-kit-java) v1.0.0 |
| **Controles de calidad automáticos** | Validan código, diseño y reglas de arquitectura dentro de `/implement-us`, en cada PR y al cerrar cada iteración. En §5.4 está cuáles bloquean y cuáles avisan | Hooks + CI en Cognion. Versión Java: [software_limpio_java](https://github.com/vvalotto/software_limpio_java) v0.1.0 |

**Lo que todavía no está probado:** las dos experiencias fueron con Python y con un solo desarrollador. Las herramientas para Java **ya existen**: el kit de `/implement-us` tiene un perfil hexagonal con DDD, y los controles de calidad tienen su versión Java. Se probaron con historias completas en proyectos de ejemplo, no en un proyecto real. Quedan dos brechas:
1. **usarlas en un proyecto real**, con nuestro stack y nuestras reglas;
2. **usarlas en equipo**, con seis personas que revisan y aprueban.

Conviene decirlo así en la presentación: lo probado es el método y la mecánica; las herramientas Java están listas para empezar; que funcionen en un proyecto real y con un equipo de seis es lo que prueba el Incremento 0, que se hace como **piloto constructivo** (§5.5). El detalle de las herramientas y de lo que todavía no cubren está en §5.4.

---

## 2. El recorrido del proyecto, con DDD y Event Storming adentro

Las cuatro fases acordadas el 03/12 se mantienen. **DDD y Event Storming no agregan una fase nueva:** son la técnica con la que se hacen el análisis (fase 1) y el diseño arquitectónico (fase 3).

| # | Fase acordada | Capa IEDD | Actividad | Técnica / herramienta | Artefacto | Baseline |
|---|---|---|---|---|---|---|
| 1a | Funcional | Dominio | **Relevamiento AS-IS**: qué hace hoy el sistema | Inventario liviano por ítem (§4) | Documento de Pablo, normalizado | **BL-F0** |
| 1b | Funcional | Dominio | Descubrimiento del dominio con los expertos (Laura, Mariela) | Skill **descubrimiento-dominio** | `descubrimiento-dominio.md`: actores, hechos de negocio, reglas, glosario, puntos calientes | — |
| 1c | Funcional | Dominio | **Event Storming por contexto acotado**. No se hace Event Storming big picture: cada contexto tiene el suyo, dentro del workflow por contexto (§5.1) | Taller por contexto, historia por historia, con las expertas y el equipo | Eventos, comandos, actores, modelos de lectura, políticas, reglas, agregados y puntos calientes del contexto | — |
| 1d | Funcional | Dominio → Especificación | **Especificación TO-BE**: qué debe hacer el sistema nuevo | Skill **elicitacion-rf** + plantilla US-IEDD | Requerimientos e historias con criterios de aceptación verificables | **BL-F1** |
| 2 | Atributos de calidad | Dominio | Escenarios medibles de calidad (picos de carga, disponibilidad, seguridad, auditoría) | Skill **atributos-calidad** (escenarios de seis partes del SEI, ISO/IEC 25010) | `atributos-calidad.md` | **BL-Q1** |
| 3a | Arquitectura | Arquitectura / Modelo | **DDD estratégico**: subdominios (núcleo, soporte, genérico) y bounded contexts. La clasificación define la estrategia constructiva y la división del equipo | Hipótesis desde BL-F0, revisada al cerrar cada contexto | Mapa de contextos | — |
| 3b | Arquitectura | Arquitectura | Arquitectura de referencia: estilo, módulos, stack, **capas anticorrupción** para los servicios expuestos y las integraciones (sistema municipal, Autenticar, ARCA/ANSES) | Skill **arquitectura-referencia** + ADRs | `arquitectura-referencia.md` + `adr/` | **BL-A1** |
| 3c | Arquitectura | Modelo | Plan de incrementos ordenado por riesgo y dependencia | — | `plan-incrementos.md` | (dentro de BL-A1) |
| 4 | Construcción | Modelo → Implementación | Por cada bounded context, el **workflow por contexto** (§5.1): **DDD táctico** (agregados, eventos, invariantes), maquetas, specs y plan de iteraciones. Dentro, el **workflow por iteración** (§5.2) y, por cada especificación, el **workflow por especificación** (§5.3): las invariantes pasan a ser las **pre y postcondiciones** de cada especificación → `/implement-us` | Event Storming del contexto + `/implement-us` + controles de calidad | Modelo, maquetas, código, tests, reporte por especificación | **BL-001…** por incremento |

**Por qué este orden importa:**
- Una especificación normalizada (pre/post/invariantes) **necesita el modelo de dominio aprobado**. Si se especifica antes, se termina normalizando el sistema actual con sus problemas. Ejemplo concreto: en el borrador de Pablo, la HU-20 consagra unos 1.361 roles; eso es un síntoma a rediseñar, no un requisito a especificar.
- Las skills producen insumos para la capa siguiente: `descubrimiento-dominio.md` alimenta el Event Storming; los requerimientos y atributos de calidad alimentan la arquitectura de referencia; esta alimenta el Plan de CM (skill **plan-cm**).

> Las skills que nombraste, **descubrimiento-dominio** y **atributos-calidad**, son las piezas de elicitación. La cadena se completa con **elicitacion-rf**, **arquitectura-referencia** y **plan-cm**, que ya están disponibles.

---

## 3. Gates: qué se aprueba, quién lo aprueba

| Gate | Se aprueba | Aprueba (propuesta, la decide el equipo) | Bloquea |
|---|---|---|---|
| BL-F0 Relevamiento AS-IS | Inventario completo del alcance actual | Pablo + Laura/Mariela | No: es una foto del sistema actual |
| BL-F1 Especificación TO-BE | Requerimientos e historias verificables, glosario, reglas | Laura/Mariela (dominio) + Marcelo (alcance) | Sí, para empezar la arquitectura |
| BL-Q1 Atributos de calidad | Escenarios priorizados y medibles | Marcelo + Sebastián/Mati | Sí, para empezar la arquitectura |
| BL-A1 Arquitectura | Bounded contexts, estilo, stack, ADRs, plan de incrementos | Marcelo (técnico) + Víctor (método) | Sí, para empezar a construir |
| Modelo de dominio y maquetas del contexto | El modelo y las pantallas finales, después de recorrer todas las historias de Pablo del contexto | El equipo, con Laura/Mariela | Sí, para las especificaciones |
| Especificaciones y plan de iteraciones del contexto | Todas las especificaciones y su agrupación en iteraciones | El equipo | Sí, para construir el contexto |
| Especificación (PR) | Código + tests + controles en verde (§5.4) | Un revisor distinto del autor | Sí, para integrar a `develop` |
| Iteración | Resultado verificable de punta a punta, revisión de diseño sin críticos pendientes y mini retrospectiva | El equipo | Sí, para empezar la iteración siguiente |
| Incremento | UAT de dos capas sin hallazgos bloqueantes e informe de ArchitectAnalyst revisado | Funcional + técnico | Sí, para pasar a `main` y etiquetar |
| Producción | Pentest y escaneo de dependencias | Lo que defina la Muni | Sí |

Regla de retorno: si una capa descubre que falta algo de una capa anterior, se corrige el artefacto anterior y se vuelve a aprobar. No se arregla "en silencio" en el código ni en la historia.

---

## 4. Qué se le pide hoy a cada ítem del relevamiento (BL-F0)

Objetivo: **cubrir todo el alcance a lo ancho antes de profundizar**. Esto no es la especificación final, y no hace falta escribir precondiciones, invariantes ni Gherkin todavía.

| Campo | Qué poner | Ejemplo |
|---|---|---|
| **Actor y objetivo** | Quién lo hace y para qué, en una línea | "Operador de mesa de entrada registra una solicitud para que el vecino acceda al beneficio" |
| **Reglas** | Las reglas de negocio que se conocen, una por línea, numeradas (RN-01, RN-02…) | "RN-03: un DNI no puede tener dos solicitudes activas del mismo programa" |
| **Excepciones** | Qué pasa cuando algo sale mal o no aplica | "Si el DNI no valida contra Autenticar…" |
| **AS-IS: mantener / cambiar / eliminar** | Una decisión preliminar sobre lo que hace el sistema actual, con una línea de por qué | "Cambiar: hoy la regla está hardcodeada" |
| **Dolor o requisito de calidad** | Lo que hoy duele: lentitud, caídas, reportes, permisos | "Se cae en el pico de inscripción de marzo" |
| **Preguntas abiertas** | Lo que no se sabe y a quién preguntarle | "¿Quién define los topes por programa? (Laura)" |

Además del listado de ítems, sumar tres listas cortas que hoy faltan en el borrador:
- **Servicios que el sistema expone a otros** (no se pueden romper).
- **Integraciones** que consume (sistema municipal, guía de trámites, Google, Autenticar, QR, ARCA/ANSES).
- **Glosario** de términos tal como los usan en la Muni.

Para que rinda el tiempo: **primero cubrir todos los ítems con estos seis campos, aunque queden incompletos**. El detalle llega después, en el descubrimiento con las skills y en el Event Storming.

---

## 5. Construcción: tres ciclos

La construcción tiene tres ciclos, uno dentro del otro. El **workflow por contexto acotado** (el incremento) va desde las historias de Pablo hasta el contexto construido. Dentro corre el **workflow por iteración**, una vez por cada grupo de especificaciones. Y dentro de cada iteración, el **workflow por especificación**, una vez por cada una.

| Ciclo | Qué es | Cómo cierra | En GitHub |
|---|---|---|---|
| **Incremento** | Un contexto acotado completo, o una parte entregable si el contexto es grande | UAT, arquitectura medida (ArchitectAnalyst), línea base `BL-NNN`, paso a `main` y tag SemVer | Milestone |
| **Iteración** | Un grupo de especificaciones que juntas dan un resultado verificable de punta a punta | Resultado verificado, diseño revisado (DesignReviewer) y mini retrospectiva | Label en los Issues |
| **Especificación** (`US-incremento.iteración.número`) | La unidad que se construye con `/implement-us`: una historia de Pablo completa o una parte | PR revisado e integrado a `develop` | Issue + archivo + rama |

- **Historia** se usa solo para las historias de Pablo (HU-xx del relevamiento). No son unidades de construcción: cada una genera una o más especificaciones, que en conjunto cubren todas sus reglas.
- El prefijo `US-` se mantiene porque es el que usa `/implement-us`.
- Los tres ciclos son los de Cognion. Allí el modelado es la "Iteración 0"; acá es la primera parte del incremento, porque las iteraciones se planifican recién con las especificaciones listas. AtaraxiaDive usó los mismos tres niveles con otros nombres: subproyecto, incremento y US.

```mermaid
flowchart TD
  H[1. Todas las historias de Pablo del contexto] --> ES
  subgraph PH[2. Por cada historia, ajustando las anteriores]
    ES[Event Storming] --> M[Modelo de dominio] --> Q[Maquetas]
    Q -. siguiente historia .-> ES
  end
  Q --> V[3. Validación del contexto completo<br/>checkpoint: equipo, Laura y Mariela]
  V --> S[4. Especificaciones]
  S --> P[5. Plan de iteraciones<br/>checkpoint: equipo]
  P --> I[6. Iteraciones]
  I --> C[7. Cierre del incremento<br/>con ArchitectAnalyst]
  I -. cada iteración .-> WI
  subgraph WI[Workflow por iteración]
    t[Tomar sus especificaciones] --> imp[Implementar cada una] --> pp[Probar de punta a punta] --> dr[Revisar el diseño<br/>con DesignReviewer] --> mr[Mini retrospectiva]
  end
  imp -. cada especificación .-> WE
  subgraph WE[Workflow por especificación]
    b["/implement-us con 3 aprobaciones"] --> c[Controles en CI] --> d[PR con revisión de otra persona] --> e[Merge a develop]
  end
```

### 5.1 Workflow por contexto acotado (incremento)

1. **Historias de Pablo.** Se toman todas las historias del contexto, con sus reglas, y se define en qué orden recorrerlas.
2. **Por cada historia: Event Storming, modelo de dominio y maquetas.** El taller saca eventos, comandos, actores, modelos de lectura, políticas, reglas y dudas de la historia, y los agrupa en agregados. La IA propone el modelo (agregados, entidades, objetos de valor, eventos, invariantes y contratos con otros sistemas) y las maquetas para operarlo. El modelo es **uno solo por contexto**: cada historia nueva lo completa y ajusta el modelo y las maquetas de las anteriores.
3. **Validación del contexto completo.** Terminadas todas las historias, se revisan juntos el modelo y las maquetas finales. *Checkpoint: valida el equipo, con Laura y Mariela.*
4. **Especificaciones.** Con todo lo validado se generan las especificaciones, con pre y postcondiciones tomadas del modelo. Cada una cubre una historia de Pablo completa o una parte, y entre todas cubren todas las reglas.
5. **Plan de iteraciones.** Se propone recién cuando están todas las especificaciones, y las agrupa. Una iteración puede combinar especificaciones de historias distintas. *Checkpoint: el equipo aprueba las especificaciones y el plan.*
6. **Iteraciones.** Cada una corre el workflow por iteración. La primera es la más chica posible.
7. **Cierre del incremento.** Prueba de aceptación del contexto completo, línea base, versión etiquetada, retrospectiva y revisión del mapa de contextos con lo aprendido. Como no hay Event Storming big picture, este paso es el que mantiene la vista del dominio entero. **ArchitectAnalyst** mide la arquitectura: ciclos entre paquetes, violaciones de capas, acoplamiento y estabilidad. Informa y no bloquea; el equipo decide en la retrospectiva qué hacer con cada hallazgo crítico. La medición queda en la línea base, para comparar con el incremento siguiente.

Si un paso descubre que falta algo de uno anterior, se vuelve a ese paso y se aprueba otra vez (regla de retorno, §3).

### 5.2 Workflow por iteración

1. **Tomar sus especificaciones.** Las que el plan asignó a la iteración, ya aprobadas.
2. **Implementar cada una.** Una vuelta del workflow por especificación por cada una.
3. **Probar de punta a punta.** Se verifica el resultado definido para la iteración, con todo integrado en `develop`.
4. **Revisar el diseño.** Se corre DesignReviewer sobre todo el código, no solo lo nuevo: acoplamiento, dependencias circulares y clases con demasiadas responsabilidades se ven al comparar clases entre sí. Cada hallazgo crítico se corrige o se acepta con su motivo antes de cerrar la iteración.
5. **Mini retrospectiva.** Los ajustes del método se aplican en la iteración siguiente. Con la última iteración se pasa al cierre del incremento.

### 5.3 Workflow por especificación

```
main      ← solo versiones etiquetadas al cerrar un incremento (vX.Y.Z)
develop   ← integración; un PR por especificación
  feature/US-X.Y.Z-desc-corta
  fix/desc-corta
  hotfix/desc-corta   ← desde main, para urgencias de producción (agregado para Beneficiarios)
```

1. Especificación aprobada (Issue + archivo de spec con pre/post/invariantes tomadas del modelo aprobado y **criterios de aceptación numerados**). Sin criterios de aceptación, `/implement-us` no arranca.
2. Rama → `/implement-us` (con las tres aprobaciones humanas: BDD, plan, documentación). El control de calidad es una de sus fases: si no alcanza, vuelve al código.
3. Controles automáticos en CI sobre el PR. Lo que es bloqueante, bloquea (§5.4).
4. PR a `develop` con revisión de otra persona → merge → el Issue se cierra y la matriz de trazabilidad avanza.
5. Al cierre del incremento: UAT de dos capas (automatizada + contra la API real), baseline `BL-NNN` con inventario, métricas, decisiones y retrospectiva, tag SemVer y CHANGELOG. ArchitectAnalyst mide la arquitectura y la medición queda en la baseline.

### 5.4 Las herramientas para Java

Son dos, de código abierto y con versión publicada:

- **[claude-dev-kit-java](https://github.com/vvalotto/claude-dev-kit-java) v1.0.0** trae `/implement-us` con las diez fases y las tres aprobaciones. Se instala en el repositorio de código y queda versionado con él: todo el equipo usa la misma versión y el mismo perfil.
- **[software_limpio_java](https://github.com/vvalotto/software_limpio_java) v0.1.0** trae los controles de calidad: CodeGuard (código), DesignReviewer (diseño) y ArchitectAnalyst (arquitectura).

**Perfil propuesto:** `hexagonal-ddd-bc`, con un módulo Maven por contexto acotado. Coincide con la arquitectura propuesta: el dominio no conoce la base ni el framework, y un contexto habla con otro solo a través de su API.

**Controles, por ciclo:**

| Momento | Control | Qué revisa | ¿Bloquea? |
|---|---|---|---|
| Commit | CodeGuard | Estilo, complejidad y errores frecuentes en los archivos del commit | No, avisa |
| Especificación, dentro de `/implement-us` | JUnit y Cucumber | Tests y escenarios acordados | Sí |
| | ArchUnit | Reglas de capas y de contextos | Sí: es un test más |
| | JaCoCo | Cobertura de los archivos de la especificación. Valor sugerido: 90 % | Sí |
| | CodeGuard | Complejidad (máximo sugerido: 10) y seguridad básica | Sí. El resto de sus hallazgos queda como advertencia |
| PR a `develop` (CI) | `./mvnw verify` | Todos los tests, los escenarios y las reglas de capas | Sí |
| | Tests de contrato | Los servicios que no se pueden romper (§7) | Sí. No viene en el kit |
| | OWASP Dependency-Check | Dependencias con vulnerabilidades conocidas | Sí. No viene en el kit |
| Cierre de iteración | DesignReviewer | Diseño: acoplamiento, dependencias circulares, clases con demasiadas responsabilidades, SpotBugs | Los críticos se resuelven o se aceptan. También puede correr en cada PR |
| Cierre de incremento | ArchitectAnalyst | Métricas de arquitectura y su tendencia | No, informa |

Los límites se guardan en `softwarelimpio.toml`, en el repositorio, y los acuerda el equipo.

**Lo que todavía no cubren, y se resuelve en el piloto:**

| Tema | Situación | Propuesta |
|---|---|---|
| Spring Boot en varios módulos | El perfil hexagonal no trae Spring, y los dos perfiles propios de Spring no son hexagonales por contexto | Definir la combinación en la primera especificación técnica (US-0.1.1) y dejarla escrita en `docs/plans/PROJECT-CONTEXT.md`, que prevalece sobre el perfil |
| Dos contextos que se comunican | El kit define cómo hacerlo, pero no lo probó con un ejemplo | Mirarlo en el primer contexto posterior al piloto que dependa de otro |
| Frontends (React, Expo) | El kit cubre solo Java | Acordar aparte cómo se especifican, construyen y controlan las pantallas |
| Uso real | Se probó en proyectos de ejemplo y no lo usó todavía alguien que no lo conozca | Es lo que mide el piloto |

**Qué necesita cada persona:** JDK 21 o posterior, Git y Claude Code. El proyecto usa Maven (el kit no funciona con Gradle), que se descarga solo. Está probado en macOS y Linux. En Windows no se probó: lo más parecido es usar WSL.

### 5.5 Piloto constructivo (Incremento 0)

Antes de construir en serio, el equipo recorre los tres ciclos en un contexto acotado y de bajo riesgo, con datos ficticios. El resultado es ese contexto completo, funcionando y validado por el equipo en un ambiente de prueba. Al construirlo se prueban el método, el kit Java de `/implement-us` y los controles. Propuesta: contexto **Destinatarios** con su funcionalidad completa (HU-01, HU-22.1 y HU-30), en un solo incremento, con tres iteraciones. Detalle en [`2026-12-24_propuesta-piloto-constructivo.md`](2026-12-24_propuesta-piloto-constructivo.md).

Después del piloto se evalúa un Event Storming de los flujos más críticos de toda la aplicación.

---

## 6. Reglas de gestión que se adoptan

- **Fuentes de verdad:** código y tests > baselines > ADRs > matriz de trazabilidad > guía operativa para la IA (`CLAUDE.md`) > README.
- **Estado en el encabezado de cada documento:** vigente, histórico, evidencia, operativo, derivado o superseded. Lo obsoleto se marca, no se maquilla.
- **ADR** con plantilla fija, incluida la sección "Impacto en configuración" para decisiones de stack.
- **Matriz de trazabilidad** con cuatro estados: Planificado → Especificado → Implementado → Validado.
- **Los cambios se registran en la baseline** (sección "Decisiones"), no en un registro paralelo.
- **Ajuste antes de seguir:** al cerrar un incremento se evalúa si hace falta un ciclo corto de ajuste técnico y documental.

---

## 7. Lo que se agrega por ser una reingeniería

| Necesidad | Propuesta |
|---|---|
| Inventario del sistema actual | Ítems de configuración del legado (`CI-L##`): módulos, servicios, integraciones, informes |
| Servicios que no se pueden romper | Tests de contrato como control bloqueante |
| Convivencia con el sistema actual y migración | ADR temprano (reemplazo gradual o corte) + incremento de migración con DoD propio |
| Ambientes de la Muni | Desarrollo → homologación (UAT) → preproducción (pentest, carga) → producción |
| Seguridad | Pentest antes de producción + escaneo de dependencias en cada PR |
| IA y datos personales | No usar datos reales en prompts; datos sintéticos o anonimizados para pruebas |

Lo que **no** se trae de las referencias: el aprobador único, los registros de aprendizajes del ensayo (salvo que se decida usar Beneficiarios como tercer caso) y el despliegue en la nube. El kit mide solo el tiempo de cada fase: sirve para calibrar el método en el piloto, no para evaluar personas.

---

## 8. Secuencia de adopción propuesta

| Paso | Qué | Quién | Resultado |
|---|---|---|---|
| 1 | Respuesta a Pablo con el formato del §4 (es neutral respecto del método: sirve con cualquier decisión posterior) | Víctor | Pablo avanza sin esperar |
| 2 | Reunión con Marcelo: presentar esta base operativa con material breve y evidencia concreta de las referencias | Víctor + Marcelo | Aval del sponsor y decisión sobre DDD/Event Storming |
| 3 | Repositorio andamio mínimo: estructura, plantillas (historia, ADR, baseline), BL-F0 cargada y un PR de ejemplo | Víctor | El equipo ve que el andamio ya existe |
| 4 | Presentación al equipo completo: se presenta como experiencia probada que ahorra trabajo; roles, nombres y convenciones los decide el equipo | Marcelo + Víctor | Acuerdo del Plan de CM |

El andamio de código (proyecto Java, CI, kit de `/implement-us` instalado con su perfil) se arma **después de BL-A1**, cuando el stack esté decidido. Armarlo antes es apostar a decisiones que todavía no se tomaron. **Excepción:** el piloto constructivo (§5.5) arma un andamio mínimo para probar el método. No fija el stack definitivo, que se decide en BL-A1.

---

## 9. Supuestos pendientes (preguntas sin responder, a propósito)

| # | Supuesto con el que trabaja este documento | Pendiente de confirmar |
|---|---|---|
| S1 | El código va a GitHub, igual que la documentación | Repositorio y CI de la Muni o de UNSAM |
| S2 | Los despliegues los opera la Muni con un procedimiento a acordar | Quién despliega y acceso a homologación y preproducción |
| S3 | Roles por gate como en el §3 | Validación del equipo y aprobador del lado de la Muni |
| S4 | Baselines documentales `BL-F0`, `BL-F1`, `BL-Q1`, `BL-A1`, y de construcción `BL-001…` con tags `vX.Y.Z` | Esquema de tags definitivo |
| S5 | Beneficiarios no es parte formal del ensayo IEDD | Si se usa como tercer caso |
| S6 | El equipo puede usar Claude Code, sin enviar datos reales | Herramientas, licencias y restricciones de la Muni |
| S7 | El equipo trabaja en macOS, Linux o WSL, con JDK 21 o posterior y Maven | Sistema operativo de cada integrante y herramienta de compilación actual |
