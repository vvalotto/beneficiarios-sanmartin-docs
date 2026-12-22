# Guía de entrevista: descubrimiento del dominio de Beneficiarios

> Estado documental: operativo (uso interno del entrevistador) · Fase 1b (descubrimiento del dominio) de la Base Operativa
> Fuente editable: https://claude.ai/artifact/1Jq4AU8UsZKZnsz3rBWP1o
> Última actualización: 2026-12-22

Guía para quien conduce. A las participantes se les envía la convocatoria aparte, no esta guía: si leen las preguntas de antemano, llegan con respuestas armadas y se pierde lo que el skill busca, que es escuchar el dominio en sus palabras.

## Objetivo, participantes y roles

La entrevista cubre las fases 1 y 2 del skill descubrimiento-dominio (apertura y exploración) y corresponde a la fase 1b de la Base Operativa. El objetivo es obtener materia prima para el Event Storming: actores, hechos de negocio, reglas, vocabulario y, sobre todo, la lista honesta de lo que no se sabe. No se busca cerrar el alcance ni agotar cada tema.

| Rol | Quién | Qué hace |
| --- | --- | --- |
| Expertas del dominio | Laura Schaller, Mariela Schafer | Cuentan cómo funciona el negocio, con casos reales |
| Conduce | Víctor | Pregunta, repregunta y pide ejemplos. No explica ni propone soluciones |
| Observa | Pablo Villanueva | Escucha y anota en la planilla de registro en vivo. Interviene solo al cierre |
| Registro | Grabación Plaud | Con consentimiento explícito al inicio |

Duración: 90 minutos. Formato: conjunta, para que las diferencias de vocabulario entre las dos aparezcan en vivo.

## Reglas de conducción

1. **Una pregunta por vez.** La respuesta decide la pregunta siguiente; la guía es un mapa, no un guion.
2. **Pedir siempre un caso concreto.** Ante “y otros casos así” o “etcétera”: “¿Me contás uno puntual que recuerdes?”
3. **Seguir la zona que se abre** antes de pasar al bloque siguiente. No hace falta cubrir todos los bloques: lo que no se llegue a ver va a una segunda sesión o al Event Storming.
4. **Usar sus palabras, no las nuestras.** No decir “agregado”, “contexto” ni “rol R\_”. Si dicen “cupo”, preguntar qué significa “cupo” para ellas.
5. **Nombrar los supuestos.** “Me parece que estás dando por hecho que… ¿es así siempre?”
6. **“No sé” o “eso lo sabe otra persona” no es un hueco a rellenar.** Es un punto caliente: anotar la duda y quién podría resolverla, y seguir.
7. **No resolver desacuerdos entre ellas.** Registrarlos: son la mejor pista de dónde hay fronteras en el dominio.
8. **No mostrar el documento de Pablo durante la exploración.** Se usa al final, solo si quedaron puntos sin aparecer (ver el anexo).
9. **Datos personales:** los casos se cuentan sin nombres ni DNI reales.

## Desarrollo de la entrevista

Los tiempos son orientativos y suman 90 minutos. Las preguntas de cada bloque son semillas: se usan solo si la conversación no llega sola a ese tema.

### Inicio (5 min)

- Agradecer y explicar el propósito: entender el negocio con sus palabras, como insumo para el taller de Event Storming. No se evalúa a nadie ni se revisa el documento de Pablo.
- Pedir consentimiento para grabar.
- Aclarar que después reciben un resumen para corregir.

### Apertura (10 min)

Una sola pregunta abierta, sin dar estructura:

> “Contánnos qué es Beneficiarios para el Municipio: para qué existe, quiénes lo usan y qué problema resuelve. Sin orden, lo que les venga.”

Escuchar todo antes de intervenir. Anotar las zonas que mencionan al pasar: son las primeras en explorar.

### Exploración por bloques (65 min)

| # | Bloque | Min | Preguntas semilla | Qué escuchar |
| --- | --- | --- | --- | --- |
| 1 | El recorrido del vecino | 12 | “Tomemos un caso real reciente, por ejemplo la colonia de vacaciones. ¿Qué pasa desde que se abre hasta que el chico asiste?” · “¿Por dónde llega la gente: mostrador, web, app?” | Hechos de negocio en orden; diferencia entre preinscripción, inscripción y registro; cuándo se considera que alguien “tiene” el beneficio |
| 2 | Aprobación y rechazo | 8 | “¿Quién decide si una solicitud entra y con qué criterio?” · “¿Qué pasa con la que no entra? ¿Se le avisa a la persona?” | Criterios de decisión, quién decide, qué se comunica |
| 3 | Cómo nace un beneficio | 12 | “¿Quién pide crear un beneficio nuevo y qué tiene que definir?” · “¿Qué diferencia hay entre programa, beneficio y nivel?” · “¿Qué pasa con un beneficio al año siguiente?” | Vocabulario de la oferta; vigencias; quién es dueño de cada beneficio |
| 4 | Cupo y repetición | 8 | “¿Qué significa para ustedes que un beneficio esté completo?” · “¿Una persona puede anotarse dos veces en lo mismo? ¿Por qué sí o por qué no?” | Si “cupo” significa una cosa o varias; reglas de repetición y sus excepciones |
| 5 | Después de otorgado | 8 | “¿Qué pasa si alguien necesita cambiar de sede u horario, o deja de ir?” · “¿Cuándo dicen que alguien usó el beneficio?” · “¿Qué hacen con quien se presenta sin estar anotado?” | Ciclo de vida posterior; definición de consumo; asistentes no inscriptos |
| 6 | Personas y familias | 6 | “¿Cómo manejan a los menores y sus tutores?” · “¿Qué pasa cuando una persona aparece dos veces?” | Relaciones familiares, duplicados, establecimientos |
| 7 | Quién ve qué | 5 | “¿Quiénes trabajan con el sistema en el Municipio y qué debe poder ver o hacer cada uno?” | Alcance por área, programa u oficina, en términos de negocio |
| 8 | Comunicación con el vecino | 3 | “¿Cómo se enteran las personas de las novedades?” · “¿Para qué usan el código QR?” | Canales; cuántos QR hay y para qué sirve cada uno |
| 9 | Afuera del sistema | 3 | “¿Con qué otras áreas o sistemas intercambian información?” · “¿Qué llevan en planillas aparte?” · “¿Qué informes les piden las autoridades?” | Integraciones vistas desde el negocio; trabajo paralelo; metas |

### Dolores y momentos críticos (5 min)

> “¿Qué les genera más trabajo extra hoy? ¿Hay momentos del año en que todo se complica?”

Escuchar sin profundizar: son candidatos a atributos de calidad y se tratan en la fase 2.

### Cierre (5 min)

- “¿Qué no les preguntamos que deberíamos haber preguntado?”
- “¿Quién más sabe de lo que quedó abierto?”
- Turno de Pablo, si anotó algo para repreguntar.
- Explicar los próximos pasos: resumen para validar y luego el taller de Event Storming.

## Qué registrar en vivo

Planilla para Pablo como observador. La grabación cubre el resto; esta lista sirve para el cierre y para que yo procese la transcripción más rápido.

| Qué anotar | Ejemplo | Minuto aprox. |
| --- | --- | --- |
| Palabra que usan distinto entre ellas o en distintos momentos | “Cupo” usado para la sede y para el beneficio |  |
| “No sé” o “eso lo sabe X” | “Eso lo maneja Presupuesto” |  |
| Caso concreto que contaron | Colonia de vacaciones de enero |  |
| Desacuerdo entre las expertas |  |  |
| Regla dicha al pasar | “A los menores siempre les pedimos el tutor” |  |
| Algo que Pablo quiere repreguntar al cierre |  |  |

## Anexo: verificaciones contra BL-F0 (solo para el entrevistador)

Son las observaciones de `01-funcional/bl-f0/observaciones.md` que deberían surgir solas en la conversación. No se leen en voz alta. Si al llegar al cierre alguna no apareció, se pregunta de forma neutral, sin dar la respuesta del documento.

| Observación | Bloque donde debería aparecer | Pregunta neutral si no apareció |
| --- | --- | --- |
| OBS-09 Cupo en tres lugares | 4 | “¿El cupo es siempre el mismo, o hay distintos según dónde se mire?” |
| OBS-10 Doble registro distinto en backoffice y app | 4 | “¿La regla de no anotarse dos veces es igual si se anota por la app?” |
| OBS-02 Reglas de consumo (HU-27) | 5 | “¿Quién define cuándo un beneficio se considera usado?” |
| OBS-06 Ciclo de vida posterior | 5 | “¿Se puede cambiar algo de un beneficio ya otorgado?” |
| OBS-07 Asistentes no inscriptos | 5 | “¿Qué pasa después con los datos de quien asistió sin estar anotado?” |
| OBS-11 Domicilio por barrio o por mapa | 6 | “¿Qué tan preciso necesitan el domicilio y para qué lo usan?” |
| OBS-08 Notificaciones push o internas | 8 | “¿Los avisos de la app les llegan aunque no la abran?” |
| OBS-12 Tres códigos QR | 8 | “¿Cuántos códigos QR distintos hay y quién usa cada uno?” |
| OBS-14 Declaración jurada | 1 | “Al preinscribirse, ¿la persona declara algo o acepta alguna condición?” |
| OBS-05 Términos sin definir | Todos | Anotar cómo usan: actividad, categoría, consumo, lugar, registro, relacionados |

Lo que no se resuelva queda como punto caliente para el Event Storming. No se fuerza una respuesta.
