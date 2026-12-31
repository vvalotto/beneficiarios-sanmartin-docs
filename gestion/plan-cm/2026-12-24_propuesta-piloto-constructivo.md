# Propuesta de piloto constructivo y encuentros de descubrimiento

> Estado documental: borrador · Para presentar al equipo
> Relacionado: [Base Operativa v0.4](2026-12-11_base-operativa-proyecto.md) (§5) · [BL-F0](../../01-funcional/bl-f0/README.md) · [Propuesta de atributos de calidad](../../02-atributos-calidad/propuesta/README.md)
> Versión editable: [Claude Docs](https://claude.ai/artifact/AdYv1zdh9VibvSkAQZczqe)
> Autor: Víctor Valotto · Última actualización: 2026-12-31

## Objetivo de la propuesta

Proponemos hacer un **piloto constructivo**: construir de punta a punta un único contexto acotado, con toda su funcionalidad. El objetivo es probar cómo trabaja el equipo con el método antes de encarar la construcción real.

El resultado es una parte de la aplicación funcionando y validada por el equipo, en un ambiente de prueba. No es un MVP ni llega a producción. Al construirla se pone a prueba el proceso:

- **El método IEDD**: fases, baselines y gates con aprobación humana.
- **La ejecución asistida por IA** con `/implement-us`: de la especificación al plan, el código y las pruebas, con checkpoints humanos.
- **Los controles de calidad automáticos** para Java, dentro de `/implement-us` y en CI.

En paralelo, proponemos tres encuentros de trabajo para descubrir y validar lo que todavía no sabemos: el dominio, los atributos de calidad y los límites entre contextos.

## Dónde estamos

Ya existen la base metodológica y el primer relevamiento. Todo está en el [repositorio de activos](https://github.com/vvalotto/beneficiarios-sanmartin-docs) como borrador:

| Activo | Qué es | Estado |
| --- | --- | --- |
| [Base Operativa](https://github.com/vvalotto/beneficiarios-sanmartin-docs/blob/main/gestion/plan-cm/2026-12-11_base-operativa-proyecto.md) | Fases, baselines, gates y construcción asistida por IA | Borrador v0.4 |
| [BL-F0](https://github.com/vvalotto/beneficiarios-sanmartin-docs/tree/main/01-funcional/bl-f0) | Relevamiento AS-IS de Pablo: 32 fichas, 91 reglas de negocio, glosario, integraciones y 19 observaciones | Borrador, falta validar |
| [Propuesta de atributos de calidad](https://github.com/vvalotto/beneficiarios-sanmartin-docs/tree/main/02-atributos-calidad/propuesta) | 17 atributos candidatos con 24 escenarios, clasificación e impacto propuestos | Borrador, para la sesión de calidad |
| [Convocatoria a la entrevista de dominio](https://github.com/vvalotto/beneficiarios-sanmartin-docs/blob/main/01-funcional/2026-12-22_convocatoria-entrevista-descubrimiento-dominio.md) | Encuentro con Laura y Mariela | Operativo |

Todavía no hay mapa de contextos acotados validado, ni Event Storming, ni requerimientos TO-BE (BL-F1).

## Decisiones de enfoque

Estas son las decisiones que proponemos tomar como punto de partida. Están abiertas a discusión con el equipo.

1. **Diseño guiado por el dominio (DDD).** La solución se piensa desde el dominio de Beneficiarios y su lenguaje, no desde las tablas ni las pantallas actuales.
2. **Contextos acotados como primera decisión de arquitectura.** El sistema se divide en contextos, cada uno con su propio modelo, su lenguaje y su contrato con los demás.
3. **Cada contexto es también una unidad de construcción.** Los contextos no solo modularizan funcionalmente: también ordenan cómo se divide el equipo. Cada subequipo es dueño de uno o más contextos.
4. **La clasificación del contexto define cómo se construye.**
   - Los de **núcleo** se construyen con más cuidado y con quienes más conocen el dominio.
   - Los **de soporte** se resuelven de forma más simple.
   - Los **genéricos** se compran o se integran.
5. **Tres ciclos, uno dentro del otro.** El primero es el incremento: un contexto acotado, desde las historias de Pablo hasta tenerlo construido. El segundo es la iteración, que implementa un grupo de especificaciones. El tercero es la especificación, que se construye con `/implement-us`.
6. **Event Storming por contexto, no del dominio entero.** Cada contexto tiene su propio Event Storming, que se hace historia por historia sobre un único modelo. El mapa de contextos es una hipótesis que se revisa al cerrar cada contexto. Después del piloto evaluamos un Event Storming de los flujos más críticos de toda la aplicación.
7. **Primero un piloto constructivo.** Antes de construir en serio, el equipo recorre los tres ciclos en un contexto, para ajustar el método con evidencia propia. El piloto cumple la función del Incremento 0 previsto en la Base Operativa.

## Hipótesis de contextos acotados

Una primera lectura de BL-F0 sugiere ocho contextos. **Es una hipótesis para discutir, no un diseño.** Su función es darle al piloto un límite claro y tener un mapa que se corrige contexto por contexto, en lugar de una hoja en blanco.

| Contexto (hipótesis) | Qué resuelve | Ítems de BL-F0 | Tipo propuesto |
| --- | --- | --- | --- |
| Beneficios | Definir programas y beneficios: niveles, sedes, vigencias, cupos y condiciones | HU-04, HU-21, HU-26 | Núcleo |
| Inscripción | Preinscripción, aprobación, rechazo y otorgamiento | HU-02, HU-03, HU-07, HU-10, HU-29 | Núcleo |
| Destinatarios | Personas y establecimientos: alta, búsqueda, duplicados, padrón | HU-01, HU-22.1, HU-30 | Soporte |
| Asistencia y actividades | Registro de asistencia en la app, QR, intención de asistencia | HU-06, HU-11, HU-12, HU-15, HU-16 | Soporte |
| Presupuesto y metas | Metas, objetos de gasto e integración con Major | HU-05, HU-22.2 | Soporte |
| Consultas y reportes | Reportes y listados, separados de la operación | HU-09, HU-17, HU-28 | Soporte |
| Identidad y acceso | Usuarios, roles, inicio de sesión, perfil | HU-08, HU-14, HU-18, HU-19, HU-20, HU-31 | Genérico |
| Notificaciones | Envío y consulta de notificaciones | HU-13, HU-24 | Genérico |

Quedan como aspectos transversales la auditoría (HU-25), los parámetros e integraciones (HU-23) y la sincronización de sedes con la Guía de Trámites (HU-22.3).

Preguntas que se van respondiendo en el Event Storming de cada contexto:

- ¿Beneficios e Inscripción son un solo contexto o dos? Comparten cupo y vigencias.
- ¿“Beneficiario” significa lo mismo en Destinatarios, Inscripción y Asistencia?
- ¿El modelo de roles (más de 1.300 roles hoy, RN044) es parte de Identidad o una regla del dominio de Beneficios?

## El piloto constructivo

Proponemos hacer el piloto en **Destinatarios**. Es el candidato que mejor cumple los criterios: tiene reglas reales y una integración, pero depende poco del resto y su límite difícilmente cambie en el Event Storming.

**Qué es:** el contexto Destinatarios con su funcionalidad completa, construido con el método completo, en un ambiente de prueba y con datos ficticios.

**Qué no es:** no es un MVP ni la primera versión del producto. No reemplaza nada del sistema actual y no compromete el diseño de los demás contextos.

### Criterios para elegir el contexto

- **Acotado y bien entendido:** reglas claras en BL-F0 y pocas dudas abiertas.
- **Poco acoplado** con los demás contextos.
- **Representativo:** reglas de negocio de verdad y al menos una integración, para que el pipeline se pruebe completo.
- **Fuera de los drivers de calidad y de lo más incierto:** si el riesgo técnico es alto, tapa lo que queremos aprender sobre el equipo.

### Candidatos comparados

| Candidato | A favor | En contra | Propuesta |
| --- | --- | --- | --- |
| Destinatarios | Reglas de duplicados bien definidas (RN009 a RN013), integración con padrón con contingencia (RN006), poca dependencia | Hay que decidir si los adjuntos van fuera de la base (HU-01) | **Elegido** |
| Presupuesto y metas | Acotado, integración con Major | Hay una pregunta abierta de fondo (estructura presupuestaria o plan de cuentas) y menos reglas documentadas | Alternativa |
| Notificaciones | Muy acotado | Demasiado simple para probar el método, y hay una contradicción abierta entre push e in-app (OBS-08) | Descartado |

Descartamos a propósito Inscripción, por los picos de demanda; Beneficios, por el motor de reglas; y Asistencia, por la operación sin conexión. Son los contextos con más riesgo técnico.

## Cómo se trabaja: tres ciclos

El piloto recorre tres ciclos, uno dentro del otro. El **workflow por contexto** (el incremento) va desde las historias de Pablo hasta el contexto construido. Dentro corre el **workflow por iteración**, una vez por cada grupo de especificaciones. Y dentro de cada iteración, el **workflow por especificación**, una vez por cada una.

En este documento usamos cuatro palabras con un significado fijo:

- **Historia:** siempre una historia de Pablo (HU-xx de BL-F0).
- **Especificación:** la unidad que se construye con `/implement-us`. Es una historia de Pablo completa o una parte. Se identifica como `US-incremento.iteración.número`, el formato que usa la herramienta.
- **Iteración:** un grupo de especificaciones que se implementan y se prueban juntas.
- **Incremento:** el contexto acotado completo, con su línea base y su versión.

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

### Workflow por contexto acotado (incremento)

1. **Historias de Pablo.** Se toman todas las historias del contexto, con sus reglas, y se define en qué orden recorrerlas. En el piloto: HU-01, HU-30 y HU-22.1.
2. **Por cada historia: Event Storming, modelo de dominio y maquetas.** El taller saca eventos, comandos, actores, modelos de lectura, políticas, reglas y dudas de la historia, y los agrupa en agregados. La IA propone el modelo (agregados, entidades, objetos de valor, eventos, invariantes y contratos con otros sistemas) y las maquetas para operarlo. El modelo es **uno solo por contexto**: cada historia nueva lo completa y ajusta el modelo y las maquetas de las anteriores.
3. **Validación del contexto completo.** Terminadas todas las historias, se revisan juntos el modelo y las maquetas finales. *Checkpoint: valida el equipo, con Laura y Mariela.*
4. **Especificaciones.** Con todo lo validado se generan las especificaciones, con pre y postcondiciones tomadas del modelo. Cada una cubre una historia de Pablo completa o una parte, y entre todas cubren todas las reglas.
5. **Plan de iteraciones.** Se propone recién cuando están todas las especificaciones, y las agrupa. Una iteración puede combinar especificaciones de historias distintas. *Checkpoint: el equipo aprueba las especificaciones y el plan.*
6. **Iteraciones.** Cada una corre el workflow por iteración. La primera es la más chica posible.
7. **Cierre del incremento.** Prueba de aceptación del contexto completo, línea base, versión etiquetada, retrospectiva y revisión del mapa de contextos con lo aprendido. **ArchitectAnalyst** mide la arquitectura: ciclos entre paquetes, violaciones de capas, acoplamiento y estabilidad. Informa y no bloquea; el equipo decide en la retrospectiva qué hacer con cada hallazgo crítico. La medición queda en la línea base, para comparar con el incremento siguiente. En el piloto es la primera medición: todavía no hay tendencia.

### Workflow por iteración

1. **Tomar sus especificaciones.** Las que el plan asignó a la iteración, ya aprobadas.
2. **Implementar cada una.** Una vuelta del workflow por especificación por cada una.
3. **Probar de punta a punta.** Se verifica el resultado definido para la iteración, con todo integrado en `develop`.
4. **Revisar el diseño.** Se corre DesignReviewer sobre todo el código, no solo lo nuevo: acoplamiento, dependencias circulares y clases con demasiadas responsabilidades se ven al comparar clases entre sí. Cada hallazgo crítico se corrige o se acepta con su motivo antes de cerrar la iteración.
5. **Mini retrospectiva.** Los ajustes del método se aplican en la iteración siguiente. Con la última iteración se pasa al cierre del incremento.

### Workflow por especificación

Es el que ya define la Base Operativa (§5.3): especificación aprobada → rama → `/implement-us`, con las tres aprobaciones humanas (escenarios BDD, plan y documentación) → controles automáticos en CI → PR con revisión de otra persona → merge a `develop`.

## Diseño del experimento

El piloto construye la funcionalidad completa del contexto Destinatarios (HU-01, HU-22.1 y HU-30) con el ciclo completo de la Base Operativa, desde la historia hasta el merge con CI en verde.

### Alcance

- **Incluido:** las tres historias del contexto, con sus 15 reglas. Alta de persona y de establecimiento, con adjuntos y consulta al padrón (HU-01, RN005 a RN013); búsqueda, edición, baja lógica y su reversión (HU-30, RN001 a RN004); importación masiva por CSV (HU-22.1, RN048 y RN049).
- **Apoyo mínimo de otros contextos:** inicio de sesión con los tres roles base (HU-18, HU-20 y HU-31), listas precargadas, como tipos de documento y nacionalidades (HU-21), y registro de auditoría (HU-25). Se construye solo lo necesario para que Destinatarios funcione; el resto de esas historias queda para su contexto.
- **Excluido:** lo que no es funcionalidad del contexto. La integración real con el padrón se reemplaza por un padrón simulado; lo que depende de otros contextos, como el filtro por beneficio (RN001), se resuelve con datos simulados. Tampoco incluye migración de datos ni puesta en producción.

### Un incremento, con sus especificaciones e iteraciones

El piloto es **un solo incremento**, el Incremento 0: el contexto Destinatarios completo. Las tres historias de Pablo generan ocho especificaciones, más una técnica. Es la propuesta inicial; las definitivas salen de los pasos 4 y 5 del workflow por contexto.

| Historia de Pablo | Especificaciones | Reglas |
| --- | --- | --- |
| HU-01 Alta de destinatario | Registrar una persona<br>Completar los datos desde el padrón<br>Registrar un establecimiento<br>Adjuntar documentación | RN007 a RN012<br>RN006<br>RN005 y RN013<br>Sin regla propia |
| HU-30 Gestión y búsqueda | Buscar, filtrar y ver destinatarios<br>Editar un destinatario<br>Dar de baja y deshacer la baja | RN001 a RN003<br>Sin regla propia<br>RN004 |
| HU-22.1 Importación masiva | Importar destinatarios por CSV (la historia completa) | RN048 y RN049 |
| Técnica | Base del proyecto y apoyo mínimo de otros contextos | HU-18, HU-20, HU-21, HU-25 y HU-31, solo lo mínimo |

Con esas especificaciones, el plan propone tres iteraciones:

| Iteración | Especificaciones | Resultado verificable al cerrar |
| --- | --- | --- |
| **1. Alta de personas** | US-0.1.1 Base del proyecto y apoyo mínimo<br>US-0.1.2 Registrar una persona<br>US-0.1.3 Completar los datos desde el padrón | Un asistente registra una persona, responda o no el padrón simulado, y el sistema rechaza los duplicados |
| **2. Establecimientos y búsqueda** | US-0.2.1 Registrar un establecimiento<br>US-0.2.2 Adjuntar documentación<br>US-0.2.3 Buscar, filtrar y ver destinatarios | Se registran las dos clases de destinatario, con sus adjuntos, y se encuentran combinando filtros |
| **3. Gestión e importación** | US-0.3.1 Editar un destinatario<br>US-0.3.2 Dar de baja y deshacer la baja<br>US-0.3.3 Importar destinatarios por CSV | Se corrige, se da de baja, se recupera y se importa un archivo completo. El contexto queda completo |

RN008, todo o nada al guardar, y RN005, la clase no cambia, se vuelven a verificar en cada especificación que guarda o edita.

Cada ciclo tiene su propio cierre:

- **Especificación:** PR revisado por otra persona e integrado a `develop`.
- **Iteración:** resultado verificable de punta a punta, diseño revisado con DesignReviewer y mini retrospectiva. El piloto entrega así mediciones por especificación y tres instancias para ajustar el método antes del final.
- **Incremento:** prueba de aceptación del contexto completo, medición de la arquitectura con ArchitectAnalyst, línea base `BL-001`, paso a `main` y versión etiquetada.

### Condiciones

- **Equipo:** quienes van a construir el sistema, con Pablo en el rol funcional y Laura y Mariela validando las reglas. La asignación concreta la define el equipo.
- **Duración:** a definir con el equipo. Sugerimos una caja de tiempo fija, estimada para el contexto completo, y revisarla con lo que se mida en la Iteración 1.
- **Ambiente:** repositorio de código, CI y un ambiente de prueba. Hay que definirlos antes de arrancar.
- **Herramientas:** el [kit Java de `/implement-us`](https://github.com/vvalotto/claude-dev-kit-java) (v1.0.0), con el perfil `hexagonal-ddd-bc`, y los controles de [software_limpio_java](https://github.com/vvalotto/software_limpio_java). OWASP Dependency-Check se suma aparte en CI. Cada integrante necesita JDK 21 o posterior, Git y Claude Code, en macOS, Linux o WSL. Detalle en la Base Operativa (§5.4).
- **A resolver en US-0.1.1:** cómo se combina el perfil hexagonal con Spring Boot, y cómo se construyen las pantallas, porque el kit cubre solo Java.
- **Datos:** solo ficticios. Ningún dato real entra en los prompts de la IA (Base Operativa §7).

### Qué medimos

| Aspecto | Qué miramos | De dónde sale |
| --- | --- | --- |
| Especificación | Cuántas preguntas o correcciones necesitó cada especificación antes de poder construirse | Checkpoints de `/implement-us` |
| Ciclo | Tiempo desde la especificación aprobada hasta el merge | Historial del repositorio y tiempos por fase que registra el kit |
| Retrabajo | Cuántas veces volvió el código a una etapa anterior y por qué | Checkpoints y revisiones de PR |
| Calidad | Hallazgos de los controles automáticos, de DesignReviewer por iteración y de ArchitectAnalyst al cierre, y defectos que encontró la revisión humana | CI y revisiones |
| Cobertura de reglas | Qué reglas RN quedaron verificadas con tests | Trazabilidad de tests a RN |
| Kit Java | Qué falló o faltó en `/implement-us` y en los controles al usarlos en un proyecto real y en equipo | Registro del equipo |
| Experiencia del equipo | Qué ayudó, qué estorbó y qué cambiaría cada persona | Retrospectiva |

### Criterio de éxito

El piloto sale bien si el contexto queda funcionando y validado por el equipo, y si se **aprende** lo suficiente para ajustar el método. En concreto:

- El contexto completo funciona en el ambiente de prueba y pasa la prueba de aceptación del equipo.
- Las especificaciones del alcance llegan a merge con CI en verde y con las 15 reglas del contexto verificadas por tests.
- Laura y Mariela confirman que el comportamiento coincide con lo que conocen del dominio.
- El equipo identifica los cambios concretos que necesita la Base Operativa antes de la construcción real.

## Valor agregado y devolución esperada

El piloto convierte supuestos sobre el método en evidencia propia del equipo, con un costo acotado y antes de que un error sea caro.

### Qué gana el proyecto

- **Se equivoca barato.** Los problemas del método, del kit Java o de la coordinación aparecen en un solo contexto y no en medio de la construcción real.
- **El método se ajusta con datos.** La Base Operativa pasa de propuesta a acuerdo probado.
- **Se prueba la división en contextos.** Se ve si un contexto se puede construir con su propio modelo y contrato, que es la base para dividir el equipo después.
- **Se calibra la capacidad.** El equipo tiene una primera referencia real de cuánto tarda una especificación con este método.
- **Queda infraestructura armada.** El repositorio, el CI y las plantillas sirven para la construcción real.

### Qué esperamos como devolución

Al cerrar el piloto, un informe breve con:

1. **Lo que funcionó y lo que no** del método, con los datos de “Qué medimos”.
2. **Cambios propuestos a la Base Operativa** (próxima versión): gates, plantillas, checkpoints y controles.
3. **Ajustes al kit Java** de `/implement-us` y de los controles de calidad.
4. **Lecciones sobre el contexto:** si el límite de Destinatarios se sostuvo y qué contrato necesitó con los demás.
5. **Una recomendación** sobre cómo organizar el equipo por contextos en la construcción real.

## Encuentros propuestos

Proponemos dos encuentros de descubrimiento y validación y cuatro del piloto. Los de descubrimiento alimentan las baselines y pueden hacerse mientras se prepara el piloto.

```mermaid
flowchart LR
  subgraph D[Descubrimiento y validación]
    D1[1. Dominio<br/>Laura y Mariela]
    D2[2. Calidad<br/>PO y arquitecto] -.-> BLQ[hacia BL-Q1]
  end
  subgraph P[Piloto constructivo]
    P3[3. Inicio<br/>alcance y medidas] --> P4[4. Event Storming<br/>de Destinatarios]
    P4 -- modelo y maquetas --> P5[5. Validación<br/>del contexto completo]
    P5 -- specs e iteraciones --> P6[6. Retrospectiva<br/>informe del piloto]
  end
  D1 -- insumo --> P4
```

| Encuentro | Para qué | Quiénes | Insumo | Resultado |
| --- | --- | --- | --- | --- |
| 1. Descubrimiento del dominio | Entender el dominio en palabras de las expertas: actores, hechos, reglas, vocabulario y dudas | Laura y Mariela; Víctor conduce; Pablo observa | [Convocatoria](https://github.com/vvalotto/beneficiarios-sanmartin-docs/blob/main/01-funcional/2026-12-22_convocatoria-entrevista-descubrimiento-dominio.md) y BL-F0 | Descubrimiento del dominio validado con ellas |
| 2. Atributos de calidad | Confirmar atributos, clasificación e impacto, y poner medidas a los escenarios | Marcelo como PO, Laura y Mariela, y quien conozca la arquitectura actual | [Propuesta por atributo](https://github.com/vvalotto/beneficiarios-sanmartin-docs/tree/main/02-atributos-calidad/propuesta) y el pedido de datos | Atributos priorizados y drivers confirmados |
| 3. Inicio del piloto | Acordar el contexto, el equipo, la caja de tiempo y qué se mide | Equipo constructivo, Pablo | Este documento | Plan del piloto acordado |
| 4. Event Storming de Destinatarios | Recorrer las historias de a una: eventos, comandos, actores, modelos de lectura, políticas, reglas, agregados y dudas. Puede llevar más de una sesión | Laura, Mariela, Pablo y el equipo constructivo | HU-01, HU-30, HU-22.1 y el descubrimiento del dominio | Modelo de dominio y maquetas, ajustados con cada historia |
| 5. Validación del modelo y las maquetas | Validar el contexto completo: que el modelo es correcto y que las pantallas permiten operar como se trabaja en la práctica | El equipo, con Laura, Mariela y Pablo | Modelo y maquetas finales, con todas las historias recorridas | Modelo y maquetas validados (checkpoint) |
| 6. Retrospectiva del piloto | Revisar lo aprendido y decidir los ajustes | Todo el equipo | Datos de “Qué medimos” y las mini retrospectivas | Informe del piloto y Base Operativa ajustada |

El checkpoint de las especificaciones y del plan de iteraciones se aprueba por revisión en el repositorio, sin reunión, salvo que el equipo prefiera hacerlo en un encuentro.

La entrevista de dominio está prevista para la primera semana de enero. Las demás fechas se acuerdan con el equipo.

## Qué le pedimos al equipo

Para avanzar necesitamos acordar cinco cosas:

- [ ] ¿Estamos de acuerdo con hacer un piloto constructivo antes de la construcción real?
- [ ] ¿Destinatarios es el contexto adecuado, o alguien ve un candidato mejor?
- [ ] ¿Quién conoce la arquitectura y la infraestructura del sistema actual, para la sesión de calidad?
- [ ] ¿Quiénes integran el equipo del piloto y qué caja de tiempo le damos?
- [ ] ¿Quién arma el repositorio de código y el CI, y en qué ambiente se prueba?

Con esas respuestas, el siguiente paso es fijar las fechas de los encuentros 2 a 6.
