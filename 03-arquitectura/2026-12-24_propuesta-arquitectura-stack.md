# Propuesta de arquitectura y stack tecnológico

> Estado documental: borrador · Hipótesis para validar en la fase 3b (BL-A1), registrar como ADRs
> Relacionado: [Base Operativa](../gestion/plan-cm/2026-12-11_base-operativa-proyecto.md) · [Propuesta del piloto](../gestion/plan-cm/2026-12-24_propuesta-piloto-constructivo.md) · [Atributos de calidad](../02-atributos-calidad/propuesta/README.md)
> Versión editable: [Claude Docs](https://claude.ai/artifact/NKQ1vMhJ2UEUMg4xVv9xA6)
> Autor: Víctor Valotto · Última actualización: 2026-12-31

## Qué se decide y con qué criterios

Este documento plantea tres decisiones de arquitectura para la solución nueva, cada una con sus opciones, pros y contras, y una recomendación. Son **hipótesis para discutir con el equipo**. Se confirman en la fase 3b de la Base Operativa, como ADRs, dentro de BL-A1.

1. **Estilo del backend:** microservicios, uno por contexto acotado, o un monolito modular con los contextos como módulos.
2. **Stack del backend:** Java o Python, para cada estilo.
3. **Aplicación móvil:** Android nativa, Android e iOS, o PWA.

Los frontends web (backoffice y aplicación del beneficiario) se tratan aparte, porque sirven para cualquiera de las opciones.

### Criterios

Las opciones se comparan contra lo que ya sabemos del proyecto:

| Criterio | De dónde sale |
| --- | --- |
| Picos de inscripción sin caídas | Driver propuesto RNF-C01 |
| Seguridad, pentests y versiones actualizadas | Driver propuesto RNF-C03; restricciones RES-C01 y RES-C02 |
| Servicios expuestos que no se pueden romper | RNF-C07; RES-C05 |
| Asistencia sin conexión en la app del coordinador | RNF-C08 |
| Reglas de negocio configurables | RNF-C12 |
| Testabilidad para la construcción asistida por IA | RNF-C17; Base Operativa §5 |
| Equipo de unas seis personas, dos en código | Reunión del 03/12 |
| Despliegue en servidores de la Municipalidad | RES-C03 |
| Sistema actual en Java 21, en contenedores | Reunión del 03/12 |
| Contextos acotados como unidad de construcción y de equipo | Propuesta del piloto constructivo |

## Decisión 1: estilo del backend

Recomendamos empezar con un **monolito modular** y extraer como servicio solo el contexto que lo justifique, empezando por Inscripción si los picos lo exigen. Con el equipo y la infraestructura actuales, ocho microservicios desde el inicio cuestan más de lo que resuelven.

### Las opciones

- **A. Microservicios, uno por contexto.** Cada contexto es un servicio con su propia base de datos, que se despliega por separado y se comunica con los demás por API o por eventos.
- **B. Monolito modular.** Hay un solo backend desplegable. Cada contexto es un módulo con límites que se controlan automáticamente, y adentro de cada módulo se usa arquitectura hexagonal. Cada módulo tiene su propio esquema en la base.
- **B+. Monolito modular con extracción selectiva.** Arranca como B. Un contexto pasa a ser servicio cuando aparece una razón concreta: escalar aparte, desplegar aparte o tener un equipo propio.

### Comparación

| Criterio | A. Microservicios | B. Monolito modular | B+. Con extracción selectiva |
| --- | --- | --- | --- |
| Picos de inscripción (RNF-C01) | Escala solo Inscripción | Escala todo el backend junto | Inscripción se extrae si los datos lo justifican |
| División del equipo por contexto | Fuerte: cada equipo es dueño de su servicio | Por módulo y dueños de código, en un solo repositorio | Igual que B, y como A para lo extraído |
| Operación en servidores municipales | Ocho despliegues, red entre servicios, más superficie para pentest | Un despliegue y una superficie | Uno o dos despliegues |
| Consistencia de datos | Hay que coordinar entre servicios (por ejemplo, el cupo entre Beneficios e Inscripción) | Transacciones locales | Local, salvo en lo extraído |
| Observabilidad y diagnóstico | Necesita trazas distribuidas desde el primer día | Registro y métricas de un solo proceso | Trazas solo entre el monolito y lo extraído |
| Construcción asistida por IA | Muchos repositorios y contratos que mantener en sincronía | Un repositorio, contexto completo para la IA | Igual que B |
| Costo de equivocarse en un límite | Alto: mover un límite entre servicios es una migración | Bajo: es refactorizar módulos | Bajo hasta extraer |
| Riesgo principal | Complejidad distribuida antes de tener el dominio claro | Que los límites se erosionen si no se controlan | Postergar una extracción que ya hace falta |

### Por qué recomendamos B+

- El mapa de contextos todavía es una **hipótesis**. Equivocarse en un límite es barato en un monolito modular y caro entre servicios.
- Con dos personas escribiendo código, ocho servicios suman trabajo de operación que no agrega valor al dominio.
- La arquitectura hexagonal dentro de cada módulo deja la extracción preparada: el dominio no cambia, solo los adaptadores.
- El objetivo de **dividir el equipo por contexto** se cumple igual. Cada módulo tiene dueño, contrato y pruebas propias, y las reglas de dependencia las verifica el CI.

La opción A sigue siendo válida si la Municipalidad ya opera una plataforma de contenedores con orquestación y monitoreo, o si se suman equipos que trabajen en paralelo. Ese dato hay que confirmarlo.

## Arquitectura interna de cada contexto

Cada contexto se organiza en **arquitectura hexagonal** (puertos y adaptadores), sea módulo o servicio. Hexagonal y limpia comparten el principio: el dominio en el centro, sin depender de frameworks ni de la base de datos. Proponemos el vocabulario hexagonal porque nombra directamente lo que más pesa en este sistema, que son las integraciones.

```mermaid
flowchart LR
  subgraph IN[Adaptadores de entrada]
    REST[API REST]
    EVI[Eventos entrantes]
  end
  subgraph APP[Aplicación: casos de uso]
    CU1[Dar de alta destinatario]
    CU2[Buscar destinatarios]
    subgraph DOM[Dominio: sin frameworks ni base de datos]
      AG[Agregado Destinatario<br/>Invariantes RN009 a RN013<br/>Eventos de dominio]
    end
  end
  subgraph OUT[Adaptadores de salida]
    PG[PostgreSQL]
    PAD[Cliente del padrón]
    EVO[Eventos salientes]
  end
  REST -- puerto --> APP
  EVI -- puerto --> APP
  APP -- puerto --> PG
  APP -- puerto --> PAD
  APP -- puerto --> EVO
```

| Capa | Qué contiene | Ejemplo en Destinatarios |
| --- | --- | --- |
| Dominio | Agregados, entidades, objetos de valor, eventos e invariantes. Las RN viven acá | Agregado Destinatario; invariantes de duplicados RN009 a RN013 |
| Aplicación | Casos de uso: uno por historia o por comando del Event Storming | Dar de alta destinatario; buscar destinatarios |
| Puertos | Interfaces que el dominio necesita o expone | Repositorio de destinatarios; consulta al padrón |
| Adaptadores | Implementaciones concretas: REST, persistencia, sistemas externos, mensajería | API REST; PostgreSQL; cliente del padrón con contingencia (RN006) |

### Reglas que se verifican en CI

- El dominio no importa nada de frameworks, base de datos ni otros contextos.
- Un contexto solo habla con otro a través de su API pública o de eventos. Nunca lee tablas ajenas.
- Cada integración externa tiene su adaptador, que funciona como capa anticorrupción (Base Operativa §2, fase 3b).
- Los servicios expuestos actuales (`estadoBeneficios`, `GetBeneficiosCapacitacion`) se implementan como adaptadores con tests de contrato (RNF-C07).

Esta estructura es lo que hace posible la testabilidad que necesita la construcción con IA: el dominio se prueba sin base ni integraciones, y cada regla RN queda con su test.

## Decisión 2: stack del backend

Recomendamos **Java**. El equipo ya trabaja en Java 21, el sistema actual está en Java y el ecosistema Spring trae soporte específico para monolitos modulares. `/implement-us` y los controles de calidad ya tienen su versión para Java ([claude-dev-kit-java](https://github.com/vvalotto/claude-dev-kit-java)). Falta probarlos en un proyecto real, que es trabajo del Incremento 0.

### Java o Python

| Criterio | Java | Python |
| --- | --- | --- |
| Conocimiento del equipo | Lo usa hoy | A confirmar |
| Continuidad con el sistema actual | Mismo lenguaje: facilita la convivencia y la migración | Cambio de lenguaje durante la reingeniería |
| `/implement-us` y controles | Disponibles, con perfil hexagonal y DDD; probados en proyectos de ejemplo | Ya probados en Cognion y AtaraxiaDive |
| Límites entre módulos | Spring Modulith y ArchUnit los verifican | import-linter, más manual |
| Versiones actualizadas y pentests (RES-C02) | LTS con soporte largo y ciclo previsible | Ciclo anual; hay que seguir más dependencias |
| Velocidad de escritura | Más código ceremonial | Más rápido de escribir y de leer |
| Rendimiento en picos | Muy bueno con hilos virtuales | Bueno con async, depende del diseño |

Python es viable si el equipo lo domina. El riesgo de cambiar de lenguaje en medio de una reingeniería es mayor que el de estrenar el kit Java de `/implement-us`.

### Stack propuesto por componente

| Componente | Java (recomendado) | Python (alternativa) |
| --- | --- | --- |
| Lenguaje | Java 25 LTS | Python 3.13 o 3.14 |
| Framework | [Spring Boot 4.x](https://spring.io/blog/2026/11/19/spring-boot-4-2-0-available-now/) | [FastAPI](https://fastapi.tiangolo.com/release-notes/) |
| Módulos y eventos internos | [Spring Modulith 2.x](https://spring.io/blog/2026/11/19/spring-modulith-2-2-ga-2-1-3-and-2-0-10-released/): verificación de módulos y registro persistente de eventos | Paquetes por contexto con import-linter; eventos en proceso y tabla outbox |
| Persistencia | PostgreSQL; Spring Data JPA o jOOQ; Flyway; un esquema por contexto | PostgreSQL; [SQLAlchemy 2](https://www.sqlalchemy.org/blog/); Alembic; un esquema por contexto |
| API | REST con OpenAPI (springdoc) | REST con OpenAPI (nativo de FastAPI) |
| Seguridad | Spring Security con OIDC; proveedor a definir (Autenticar u otro) | OIDC con Authlib; mismo proveedor |
| Tests y contratos | JUnit 5, Testcontainers, Pact o Spring Cloud Contract | pytest, Testcontainers, Pact o Schemathesis |
| Controles de calidad | ArchUnit, JaCoCo, CodeGuard y DesignReviewer (usan PMD, Checkstyle y SpotBugs), OWASP Dependency-Check | ruff, mypy, coverage, bandit, pip-audit |
| Observabilidad | Micrometer y OpenTelemetry | OpenTelemetry |
| Empaquetado | Maven (el kit Java no funciona con Gradle); imagen de contenedor | uv; imagen de contenedor |

### Si se elige microservicios (opción A)

A cualquiera de los dos stacks hay que sumarle, desde el primer día:

- un **API gateway** delante de los servicios;
- un **broker de mensajes** (por ejemplo, RabbitMQ) para los eventos entre contextos;
- **trazas distribuidas** y logs centralizados (OpenTelemetry con un backend de trazas);
- **orquestación de contenedores** en los servidores municipales, con despliegue y monitoreo por servicio;
- **tests de contrato entre servicios** como control bloqueante.

Con B+, estas piezas se agregan recién cuando se extrae el primer servicio.

## Frontends web

Recomendamos **React con TypeScript** para las dos aplicaciones web, con una biblioteca de componentes compartida. Son aplicaciones separadas del backend y solo consumen sus APIs, como planteó Víctor.

| Aplicación | Quién la usa | Qué la condiciona | Propuesta |
| --- | --- | --- | --- |
| Backoffice | Asistentes, administradores y coordinadores | Muchos formularios, configuración de beneficios en pasos (RNF-C10), reportes, permisos por rol | Aplicación de una sola página (SPA) en React y TypeScript |
| Aplicación del beneficiario | Vecinos: formulario de preinscripción y portal de consulta | Picos de demanda (RNF-C01), accesibilidad (RNF-C11), privacidad (RNF-C04), comprobante en PDF | React con renderizado en el servidor o páginas estáticas, para que cargue rápido en el pico |

Por qué React y TypeScript:

- **Un solo lenguaje para todos los frontends.** Si la app móvil sigue en React Native con Expo (Decisión 3), se comparten el lenguaje, las validaciones y el cliente de la API.
- **Contrato tipado con el backend.** Los tipos se generan desde el OpenAPI del backend, así un cambio de contrato rompe la compilación y no la pantalla.
- **Ecosistema amplio** para formularios, accesibilidad y pruebas de componentes.

Alternativa más simple para el backoffice: páginas generadas por el servidor (Thymeleaf con htmx en Java). Requiere menos infraestructura de frontend, pero no se comparte nada con la app móvil.

## Decisión 3: aplicación móvil

Recomendamos **mantener una app con Expo (React Native) y publicarla para Android y para iOS** desde el mismo código. Para el coordinador, una PWA no alcanza: en iOS no hay sincronización en segundo plano. Para la parte del beneficiario, una PWA sí es una alternativa razonable.

La app tiene hoy dos usuarios con necesidades distintas:

- **Coordinador:** registra asistencia con QR, código de barras o DNI (HU-06), a veces sin conexión (RNF-C08), con control de cupo (RN064).
- **Beneficiario:** muestra su QR (HU-11), consulta beneficios y actividades (HU-09, HU-12, HU-15) y recibe notificaciones (HU-13).

### Opciones

| Opción | A favor | En contra |
| --- | --- | --- |
| 1. Solo Android, con Expo (como hoy) | Sin cambios de tecnología; es donde están los usuarios actuales | Deja afuera a quienes usan iPhone (`mejoras-generales`: “hoy es solo Android”) |
| 2. Android e iOS, con Expo | Mismo código para las dos plataformas; base local y escaneo nativos para trabajar sin conexión; notificaciones confiables | Cuenta de Apple y revisión en la tienda; dos publicaciones que mantener |
| 3. PWA (aplicación web instalable) | Sin tiendas; un solo despliegue; comparte código con la aplicación web del beneficiario | En iOS no hay sincronización en segundo plano y las notificaciones solo llegan si la app está instalada en la pantalla de inicio ([firt.dev, iOS PWA](https://firt.dev/notes/pwa-ios/)); el escaneo y el trabajo sin conexión son más frágiles |

### Por qué la opción 2

- El escenario más exigente es el del coordinador sin conexión con control de cupo (ESC-B09, ESC-B15). Necesita una base local y una sincronización confiables, y eso hoy lo resuelve mejor una app nativa.
- El equipo ya usa Expo, así que publicar en iOS es un costo de distribución y no de desarrollo.
- Si publicar en las tiendas resulta una carga, la parte del beneficiario se puede llevar a una PWA, y la app nativa queda solo para el coordinador.

## Recomendación y vista de conjunto

La propuesta es un backend Java como monolito modular, con un módulo hexagonal por contexto, sobre PostgreSQL, y tres clientes separados que consumen su API.

```mermaid
flowchart TB
  BO[Backoffice web<br/>React y TypeScript] --> BE
  BW[Beneficiario web<br/>formulario y portal] --> BE
  AM[App móvil<br/>Expo, Android e iOS] -- API REST --> BE
  subgraph BE[Backend: monolito modular · Java, Spring Boot y Spring Modulith · hexagonal en cada módulo]
    direction LR
    M1[Beneficios · núcleo]
    M2[Inscripción · núcleo<br/>candidato a extraer]
    M3[Destinatarios · soporte<br/>piloto]
    M4[Asistencia · soporte]
    M5[Presupuesto · soporte]
    M6[Reportes · soporte]
    M7[Identidad y acceso · genérico]
    M8[Notificaciones · genérico]
  end
  BE --> DB[(PostgreSQL · un esquema por contexto)]
  BE --> EXT[Sistemas externos: Padrón, Major, Guía de Trámites,<br/>Autenticar, Google Maps, API ARCA y ANSES,<br/>consumidores de servicios expuestos]
```

Cada módulo habla con los sistemas externos solo a través de sus adaptadores. Inscripción es el primer candidato a extraerse como servicio si los datos del pico lo justifican.

| Decisión | Recomendación | Alternativa que queda abierta |
| --- | --- | --- |
| Estilo del backend | Monolito modular con extracción selectiva (B+) | Microservicios por contexto, si la Muni ya opera orquestación |
| Arquitectura de cada contexto | Hexagonal, con reglas de dependencia verificadas en CI | Arquitectura limpia, que es equivalente |
| Lenguaje y stack del backend | Java 25 con Spring Boot y Spring Modulith | Python con FastAPI, si el equipo lo domina |
| Frontends web | React y TypeScript, con componentes compartidos | Backoffice generado en el servidor |
| Aplicación móvil | Expo para Android e iOS | PWA para la parte del beneficiario |

## Supuestos a confirmar y próximos pasos

Las recomendaciones se apoyan en supuestos que el equipo tiene que confirmar:

| Supuesto | Por qué importa | Quién lo confirma |
| --- | --- | --- |
| La base de datos es PostgreSQL | Define persistencia, migraciones y esquemas por contexto | Equipo técnico |
| El equipo domina Java más que Python | Sostiene la Decisión 2 | Sebastián y Mati |
| La Municipalidad no opera una plataforma de orquestación de contenedores | Si la opera, la opción A cuesta menos | Municipalidad |
| Cantidad de coordinadores y beneficiarios con iPhone | Pesa en la Decisión 3 | Laura y Mariela |
| Proveedor de identidad (Autenticar u otro) | Afecta seguridad y el usuario único para app y backoffice (HU-31) | Municipalidad |

### Próximos pasos

1. Revisar este documento con el equipo junto con la propuesta del piloto.
2. Usar el piloto en Destinatarios para probar el stack recomendado a escala chica: estructura hexagonal, control de módulos en CI y kit Java de `/implement-us`. Hay que resolver cómo se combina el perfil hexagonal del kit con Spring Boot y Spring Modulith, porque el perfil no trae framework.
3. Registrar cada decisión como ADR en `03-arquitectura/adr/`, con el resultado del piloto como evidencia.
4. Cerrar las decisiones en la fase 3b, con los drivers de calidad confirmados en la sesión de atributos (BL-Q1), y aprobarlas como parte de BL-A1.
