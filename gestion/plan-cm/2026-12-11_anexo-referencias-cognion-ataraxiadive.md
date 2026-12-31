# Línea base operativa común — síntesis de AtaraxiaDive y Cognion, adaptada a Beneficiarios

> Estado documental: evidencia (anexo de la Base Operativa del Proyecto)
> Conservado como evidencia de: comparación de AtaraxiaDive y Cognion que dio origen a la Base Operativa
> Fuente: lectura de `vvalotto/ataraxiadive` (v1.0.5, SP7 cerrado) y `vvalotto/cognion` (v1.2.1, BL-021) al 2026-12-11
> Uso: insumo para el Plan de CM de Beneficiarios. No es todavía el Plan de CM.
> Última actualización: 2026-12-11

---

## 0. Resumen en cinco líneas

1. Los dos proyectos aplican el mismo marco, **IEDD** (Ingeniería de Especificaciones con DDD e IA): un ciclo de cinco capas (Dominio → Arquitectura → Modelo → Especificación → Implementación) en el que **cada paso de capa es un gate con artefacto, criterio, aprobador y carácter bloqueante**, y donde la IA trabaja en las capas bajas con humano en el circuito.
2. Cognion es la **segunda aplicación** del marco: copió el modelo de AtaraxiaDive y lo corrigió con sus lecciones (HITOs). Por eso, donde difieren, Cognion suele ser la versión "madura".
3. El esqueleto operativo común es: **documentos de entrada congelados (RF/RNF/ARQ/PLAN) → incrementos con DoD binario → US-IEDD (pre/post/invariantes) como Issue + spec → rama por US → PR a `develop` → gates automáticos → UAT de dos capas → baseline `BL-NNN` + tag SemVer en `main`**.
4. Lo que **no se traslada tal cual** a Beneficiarios: el supuesto de desarrollador único (Víctor aprueba todo), las herramientas de calidad Python-only, el despliegue en la nube y el andamiaje experimental (tracking de tiempos, HITOs para el ensayo).
5. Lo que **falta en ambos** y Beneficiarios necesita: roles de equipo con revisión cruzada, coexistencia con el sistema legado (contratos que no se pueden romper, migración de datos), cadena de ambientes de la Muni (homologación/preproducción) y gate de seguridad (pentest) antes de producción.

---

## 1. Estrategia común (el "por qué" que comparten)

| Principio | Cómo se materializa en ambos | Evidencia |
|---|---|---|
| El gate es una condición de salida, no una etapa del plan | Cada capa produce un artefacto que un humano aprueba antes de que la siguiente arranque; los retornos reingresan por el mismo gate | `docs/iedd/05-Fases-y-Gates.md` (Cognion) |
| Arquitectura fundacional antes del modelo | ADRs de estilo y stack antes del event storming por BC | `02-Marco_Conceptual_5_Capas.md` |
| DoD binario y observable | "El juez registra una performance en el celular", no "el endpoint responde 201" | `04-estrategia_desarrollo.md` (Atx), `PLAN-CM.md` §7 (Cog) |
| Documentos de entrada vs. derivados | RF/RNF/ARQ/PLAN no se reescriben retroactivamente; ADR, arquitectura y matriz sí se actualizan | `PLAN-CM.md` §2 |
| Una sola fuente de verdad por tema | Jerarquía: **Código y tests > Baselines > ADRs > Matriz > CLAUDE.md > README** | `FUENTES-DE-VERDAD-DOCUMENTAL.md` (ambos) |
| No especificar mirando el código | Anti-patrón "spec-validatoria" (HITO-29): costó revertir una US entera | Gate UX y gate de especificación |
| La infraestructura es un incremento, no una tarea de cierre | Despliegue y CI/CD con su propio DoD | HITO-34 (Atx), `PLAN-CM.md` §11 (Cog) |
| Pagar deuda antes de seguir | SP-ADJ con barrido de consistencia documental al cierre | `WORKFLOW-DESARROLLO.md` §7 |
| La IA ejecuta, el humano aprueba | `/implement-us` con checkpoints humanos en BDD, plan y documentación | `.claude/skills/implement-us` |

---

## 2. Estructura de proyecto común

Ambos repos son **monorepo (código + documentación)** con la misma forma:

```
<proyecto>/
├── CLAUDE.md                 ← estado operativo + reglas para la IA (resume, no duplica)
├── CHANGELOG.md              ← Keep a Changelog, una entrada por versión
├── .cm/baselines/            ← BL-NNN-slug.md (+ reportes .json anexos)
├── .githooks/                ← pre-commit / pre-push (activar con core.hooksPath)
├── .pre-commit-config.yaml   ← black, isort, ruff, CodeGuard
├── .github/                  ← workflows, plantilla de Issue
├── .claude/                  ← skills (implement-us), commands (/checkpoint, /resume), hooks de sesión, templates, tracking
├── docs/
│   ├── (rf/ | dominio/)      ← documentos de entrada: RF, RNF, ARQ, PLAN, visión
│   ├── iedd/                 ← marco metodológico + plantilla US-IEDD
│   ├── adr/                  ← ADR-NNN + ADR-TEMPLATE
│   ├── architecture/         ← vistas vigentes (contexto, contenedores, BCs, runtime, despliegue)
│   ├── design/               ← modelo de dominio por BC + ux/ (prototipos y wireframes)
│   ├── specs/<unidad>/       ← US-X.Y.Z.md (input de /implement-us)
│   ├── plans/                ← WORKFLOW-DESARROLLO, PLAN-CM, UAT, candidatas por incremento
│   ├── reports/              ← reporte de cierre por US
│   ├── traceability/matrix.md← RF → BC → Incremento → US → estado
│   ├── inventario/           ← mapa documental + fuentes de verdad
│   └── (contexto/ | aprendizajes/) ← HITOs
├── src/<bc>/                 ← BC-first, capas internas con regla de dependencia
├── frontend/
├── tests/{unit,integration,features,uat}/
└── quality/reports/          ← evidencia de gates
```

---

## 3. Procedimientos comunes

### 3.1 Jerarquía de trabajo

| Nivel | AtaraxiaDive | Cognion | Cierra con |
|---|---|---|---|
| Unidad de baseline | Subproyecto (SP) | Incremento | `BL-NNN` + tag + Milestone cerrado |
| Unidad de ritmo | Incremento X.Y | Iteración | DoD de integración verificable |
| Unidad de trabajo | US-IEDD X.Y.Z | US-IEDD N.M.K | Issue cerrado + PR mergeado + reporte |
| Ajuste | SP-ADJ / US-ADJ | SP-ADJ / US-ADJ (numeración global) | Mismo ciclo |

### 3.2 Unidad de trabajo: US-IEDD

- **Doble registro:** Issue de GitHub (fuente de verdad del *estado*) + `docs/specs/.../US-X.Y.Z.md` (fuente de verdad de la *especificación*).
- **Contenido:** historia en lenguaje de negocio, modelo involucrado (aggregate, VO, eventos, puertos, comandos), **precondición, postcondición, invariantes con ID**, criterios de aceptación en Gherkin, referencias a RF/BC/UX.
- **Cognion agrega:** campo `Tipo` = Feature | Spike | PoC | Modelado, con DoD por tipo (Spike cierra con ADR; Modelado cierra con aprobación explícita en el Issue).
- **Estado:** labels `backlog` / `in-progress` / `blocked`; cerrar el Issue es "terminado" (Cognion eliminó el label `done` porque se desincronizaba).

### 3.3 Gestión de ramas y commits

```
main      ← solo baselines etiquetadas (vX.Y.Z)
develop   ← integración; recibe un PR por US
  feature/US-X.Y.Z-desc-corta   (una por US)
  feature/inc-N-desc-corta      (incremento técnico sin US)
  fix/desc-corta
```

- `develop → main` **solo** al cerrar una baseline.
- Conventional Commits con ID de US: `feat(<capa>): descripción [US-X.Y.Z]`; los scopes son las **capas de la arquitectura** (domain/application/... o entities/use_cases/...), más `frontend`, `cm`, `tests`, `design`.
- GitHub: Milestone por unidad de baseline, labels por incremento y tipo, **sin Project board**.

### 3.4 Ciclo por US (orden no negociable)

1. Rama desde `develop` → verificar rama activa.
2. `/implement-us` (10 fases): 0 validación de contexto · 1 BDD ✋ · 2 plan ✋ · 3 implementación · 4 tests unitarios · 5 integración · 6 validación BDD · 7 quality gates · 8 documentación ✋ · 9 reporte final. (✋ = aprobación humana).
3. Commits atómicos → pre-commit → push (pre-push bloquea) → PR a `develop` → merge.
4. Cerrar Issue con SHAs → actualizar matriz (Especificado → Implementado).

### 3.5 Ciclo por incremento / baseline

1. Iteración 0 de **modelado** si hay BC nuevo (event storming + UX), aprobada antes de especificar.
2. Candidatas del incremento → aprobación → Issues + specs → matriz a *Especificado*.
3. US una por una hasta cerrar el Milestone.
4. DesignReviewer manual (0 CRITICAL) + verificación UX pantalla por pantalla.
5. **UAT de dos capas:** Capa 1 automatizada sobre casos de uso; Capa 2 HTTP sobre la API real. Severidad 🔴 bloqueante / 🟡 observación / ⚪ estético. Hallazgo que toca solo frontend = track informal; si toca `src/` = US formal.
6. Registrar `BL-NNN`: inventario de CIs (`CI-D` documento, `CI-C` backend, `CI-F` frontend, `CI-T` herramienta/tests), métricas, decisiones técnicas, retrospectiva.
7. Merge a `main`, tag SemVer (MINOR por incremento, PATCH por ajuste, MAJOR al pasar a operación real), CHANGELOG, matriz a *Validado*.
8. Evaluar SP-ADJ (deuda + barrido documental).

### 3.6 Estándares documentales

- **Encabezado de estado obligatorio:** `vigente | histórico | evidencia | operativo | derivado | superseded` + "Fuente de verdad para" + fecha. Lo obsoleto se rotula, no se maquilla.
- **ADR** con plantilla fija: Contexto, Opciones, Decisión, Justificación, **Impacto en configuración** (obligatorio en decisiones de stack), Consecuencias.
- **Matriz de trazabilidad** con 4 estados normalizados: Planificado → Especificado → Implementado → Validado, cada uno con su autoridad certificante.
- **Gestión de cambios dentro de la baseline** (sección "Decisiones técnicas"): AtaraxiaDive creó `.cm/changes/` y nunca lo usó; Cognion lo eliminó.
- **HITOs de aprendizaje:** hallazgos puntuales numerados globalmente, distintos de la retrospectiva.

### 3.7 Quality gates

| Momento | AtaraxiaDive | Cognion |
|---|---|---|
| Commit | black, isort, ruff, CodeGuard (advierte) | Igual + **mypy bloquea** |
| Push | DesignReviewer bloquea si CRITICAL | DesignReviewer + **trinquete** (bloquea si suben las advertencias) |
| PR a `develop` | Sin CI | **CI completo:** ruff, mypy, import-linter (contratos de capas), cobertura ≥95% dominio / ≥82% frameworks, lint y tests frontend, E2E Playwright, verificación de fila en `ajustes-por-causa.csv` |
| Cierre de incremento | DesignReviewer manual | Igual + verificación UX |
| Cierre de baseline | ArchitectAnalyst (manual, informa) | ArchitectAnalyst **retirado** (falsos positivos por bug upstream) |
| `main` | Deploy manual `fly deploy` | CD: build de imagen + GitHub Release; deploy manual a VM con script |

### 3.8 Uso de IA

- `CLAUDE.md` como contrato operativo (reglas no negociables de arquitectura, workflow resumido, qué no preguntar).
- Skill `/implement-us` (Claude Dev Kit) con perfil por arquitectura.
- Gestión de sesión: hooks SessionStart/SessionEnd, `/checkpoint`, `/resume`; Cognion suma `/docs-audit`.
- Tracking de tiempo por fase (`.claude/tracking/US-*.json`) como dato del ensayo.

---

## 4. Diferencias relevantes entre ambos

| Tema | AtaraxiaDive | Cognion | Lectura |
|---|---|---|---|
| Arquitectura interna | Hexagonal BC-first (domain/application/infrastructure/api) | Clean Architecture BC-first (entities/use_cases/interface_adapters/frameworks) | Patrón común: BC-first con regla de dependencia; el estilo interno se decide por ADR |
| Persistencia | SQLite por BC + event store | PostgreSQL | Decisión de proyecto, no de línea base |
| Unidad de baseline | Subproyecto con incrementos | Incremento con iteraciones | Cognion simplificó un nivel |
| Documentos de entrada | `docs/dominio/01..07` | `docs/rf/RF_v1, RNF_v1, ARQ_v1, PLAN_v1` | Cognion normalizó nombres y versionado |
| PLAN-CM explícito | No (repartido en WORKFLOW y CLAUDE.md) | Sí (`docs/plans/PLAN-CM.md`) | Cognion formalizó lo que Atx descubrió |
| CI | Inexistente (solo listener `@claude` y Pages) | Completo y bloqueante | Brecha grande; Cognion es la referencia |
| Gate de modelado | Fase 0 única | Iteración 0 por BC, como Issue tipo Modelado | Corrige HITO-26 (cobertura asimétrica) |
| UAT | Dos capas | Dos capas + esquema de ambientes (propio por defecto, staging en checkpoints) | Útil para Beneficiarios |
| Gestión del conocimiento | LLM wiki (rama `wiki`), graphify, Obsidian, manual mkdocs | `/docs-audit`, mapa documental, métricas de proceso | Atx más experimental |

---

## 5. Aplicabilidad a Beneficiarios

Contexto: 6 personas (UNSAM), sistema en producción desde 2016, Java 21 en servidores de la Muni, integraciones que no se pueden romper, exigencia de pentest, ambientes de homologación y preproducción existentes.

### 5.1 Se adopta tal cual (núcleo de la línea base)

- Ciclo de cinco capas con gates explícitos y retornos por gate.
- Documentos de entrada congelados: en Beneficiarios son exactamente las fases 1 a 3 ya acordadas (funcional, atributos de calidad, arquitectura) + el plan de incrementos.
- US-IEDD con pre/post/invariantes y Gherkin; Issue + spec.
- Jerarquía de fuentes de verdad y encabezado de estado documental.
- ADR con "Impacto en configuración".
- Matriz con 4 estados.
- Baselines `BL-NNN` con inventario de CIs, decisiones y retrospectiva; SemVer + CHANGELOG.
- UAT de dos capas con severidad y clasificación de track.
- Gate UX (prototipo aprobado antes de codear frontend).
- Incrementos de infraestructura con DoD propio.
- SP-ADJ con barrido documental.

### 5.2 Se adapta

| Elemento de referencia | Problema en Beneficiarios | Adaptación propuesta |
|---|---|---|
| "Víctor aprueba" en cada gate | Con 6 personas, un aprobador único es cuello de botella y no hay revisión cruzada | **Matriz de roles por gate:** funcional (Laura/Mariela/Pablo), técnico (Marcelo), revisión de código entre pares (Sebastián/Mati). PR con al menos 1 revisor distinto del autor, ramas protegidas, CODEOWNERS |
| CodeGuard / DesignReviewer / ArchitectAnalyst | Son Python-only (`software_limpio`) | Equivalentes Java: Checkstyle o Spotless (formato), PMD/SpotBugs (calidad), **ArchUnit** (reglas de capas y BCs, rol de import-linter), JaCoCo (cobertura), OWASP Dependency-Check (dependencias vulnerables, alineado al pentest). SonarQube solo si la Muni ya lo tiene. **Actualización 31/12:** los tres agentes ya tienen versión Java ([software_limpio_java](https://github.com/vvalotto/software_limpio_java)), que usa PMD, Checkstyle, SpotBugs y ArchUnit |
| `/implement-us` y perfiles del Claude Dev Kit | Perfiles FastAPI/Python | Crear perfil Java (Spring u otro, según ARQ) antes del primer incremento de código. **Actualización 31/12:** hecho, en [claude-dev-kit-java](https://github.com/vvalotto/claude-dev-kit-java) v1.0.0, con perfil `hexagonal-ddd-bc` |
| CI en GitHub Actions + deploy cloud (Fly, GCP, ghcr) | Producción en servidores de la Muni; runners de GitHub no alcanzan la red interna | CI en la plataforma que se defina; CD hasta artefacto versionado; despliegue a homologación/preproducción/producción por procedimiento acordado con la Muni |
| `develop → main` solo al cerrar baseline, `fix/` a `develop` | Un sistema en producción necesita corregir urgencias sin esperar el incremento | Agregar rama `hotfix/` desde `main`, con PATCH y merge de vuelta a `develop` |
| Repo único código + docs | Hoy existe un repo solo de documentación | Decidir: mantener repo de docs para fases 1–3 y migrar a monorepo al arrancar código, o dos repos con baselines coordinadas |
| Tags `vX.Y.Z` por baseline | El README actual propone `bl-funcional-v1.0` | Unificar: archivo `BL-NNN` como registro y un único esquema de tags (ver preguntas) |
| Labels/Milestones sin Project board | Con 6 personas hace falta ver quién hace qué | Agregar un tablero simple (GitHub Projects u otro) solo para visibilidad, sin duplicar estados |

### 5.3 No se adopta (o queda opcional)

- **Tracking de tiempo por fase** y **HITOs como evidencia del ensayo**: tienen sentido en un experimento personal; para el equipo alcanza con la retrospectiva de baseline. Opcional si querés usar Beneficiarios como tercer caso de contraste.
- **LLM wiki, graphify, Obsidian, grafo 3D**: herramientas personales de exploración.
- **Despliegue en Fly.io / GCP / ghcr**: no aplica.
- **Notas operativas que parchean bugs de herramientas** (prefijo `US-` del tracker, `Closes #N` que no cierra en `develop`, `--config` de DesignReviewer): son específicas de esas herramientas.

### 5.4 Se agrega (no existe en ninguno de los dos)

| Necesidad | Por qué | Propuesta |
|---|---|---|
| Inventario del sistema legado como CIs | Es reingeniería, no un proyecto desde cero | Prefijo `CI-L##` para módulos, servicios expuestos, integraciones e informes del sistema actual |
| Contratos de los servicios que no se pueden romper | Restricción explícita de la reunión del 03/12 | Tests de contrato (por ejemplo, OpenAPI + pruebas de contrato) como gate bloqueante en CI |
| Estrategia de coexistencia y migración de datos | +1000 roles, reglas hardcodeadas, datos históricos | ADR temprano (strangler fig o big-bang) y un incremento de migración con DoD propio |
| Cadena de ambientes | Ya existen homologación y preproducción | Desarrollo → homologación (UAT) → preproducción (pentest y performance) → producción, con criterio de promoción por ambiente |
| Gate de seguridad | La Muni exige pentest y versiones al día | Gate antes de promover a producción + escaneo de dependencias en cada PR |
| Política de uso de IA con datos sensibles | Datos personales de beneficiarios; API ARCA/ANSES | Prohibir datos reales en prompts; datos sintéticos o anonimizados para pruebas; definir qué herramientas de IA y licencias usa el equipo |
| Control de cambios con aprobación del cliente | La Muni es dueña del producto | Definir quién aprueba alcance y releases del lado municipal (CCB liviano) |

---

## 6. Debilidades detectadas en las referencias (para no heredarlas)

1. **Volumen documental:** el PLAN-CM de Cognion pesa 34 KB y el WORKFLOW 28 KB con notas de versión acumuladas. Para un equipo nuevo conviene un **núcleo operativo de 2–3 páginas** y dejar el detalle en anexos.
2. **Deriva dentro del propio PLAN-CM de Cognion:** §2 ubica el plan en `docs/cm/` (no existe, está en `docs/plans/`); §11 habla de deploy automático a Fly.io, pero ADR-021 está "en revisión" y el CD real construye la imagen y despliega a mano en una VM de GCP. El barrido documental del SP-ADJ existe justamente por esto; en Beneficiarios hay que hacerlo obligatorio en el cierre de baseline.
3. **Dependencia de herramientas propias:** varias reglas existen para compensar bugs de `software_limpio` o del Dev Kit. Con un stack Java conviene apoyarse en herramientas estándar y mantenidas. **Actualización 31/12:** el kit Java sigue siendo propio, aunque por dentro usa herramientas estándar. `./mvnw verify` corre los tests y las reglas de capas sin el kit, así que el proyecto no queda atado a él.
4. **Un único aprobador:** funciona en un proyecto personal; en equipo hay que repartir la aprobación por gate.

---

## 7. Supuestos (a confirmar)

- S1. La reingeniería mantiene Java 21 (o al menos la JVM) como stack de backend. *Si cambia el stack, cambia la sección 5.2 de herramientas.*
- S2. El equipo usará GitHub (el repo de documentación ya está ahí).
- S3. La producción queda en servidores de la Muni, sin nube pública.
- S4. El equipo funcional (Laura, Mariela, Pablo) puede revisar Markdown en PRs, o al menos comentar en GitHub.
- S5. El marco IEDD se presenta como método del proyecto; DDD y Event Storming siguen "propuestos, no confirmados".

## 8. Preguntas para Víctor

1. **Repositorio de código:** ¿la Muni o UNSAM ya tienen un repositorio y un CI (GitLab interno, Jenkins, GitHub de la Muni)? ¿El código nuevo va a GitHub junto a la documentación?
2. **Despliegue:** ¿quién despliega en los servidores de la Muni y con qué procedimiento? ¿Tenemos acceso a homologación y preproducción o lo opera la Muni?
3. **Roles:** ¿te parece la matriz de la §5.2 (funcional: Laura/Mariela/Pablo; técnico: Marcelo; pares: Sebastián/Mati)? ¿Quién aprueba del lado de la Muni?
4. **Tags de baseline:** ¿unificamos en `BL-NNN` + `vX.Y.Z` como en las referencias, o mantenemos `bl-funcional-v1.0` para las baselines documentales de las fases 1–3?
5. **Nivel de formalidad del ensayo:** ¿querés usar Beneficiarios como tercer caso del ensayo IEDD (con HITOs y tracking), o lo dejamos fuera del alcance del equipo?
6. **IA en el equipo:** ¿qué herramientas y licencias de IA tiene el equipo (Claude Code, Copilot, otras)? ¿Hay alguna restricción de la Muni sobre enviar código o datos a servicios externos?
7. **Unidad de baseline:** ¿Incremento con iteraciones (modelo Cognion, recomendado por más simple) o Subproyecto con incrementos (modelo AtaraxiaDive)?
