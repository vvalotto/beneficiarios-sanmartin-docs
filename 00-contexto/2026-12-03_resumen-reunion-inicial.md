# Beneficiarios – Contexto de la reunión del 03/12/2026

**Fuentes:** minuta enviada por Mariela Schafer (mail "Evolución Beneficiarios – Reunión: Beneficiarios - IA - Notas 03/12", 03/12/2026) y grabación Plaud "12-03 Reunión de planificación: Alcance funcional, arquitectura y desarrollo asistido por IA" (≈63 min, resumen + transcripción).
Nota: la transcripción no identifica hablantes por nombre (Speaker 1–4); las atribuciones salen de la minuta.

---

## 1. Participantes y roles

| Persona | Rol observado en la reunión |
|---|---|
| Mariela Schafer | Funcional / conocimiento del producto. Redactó la minuta. A entrevistar por Pablo. |
| Laura Schaller | Conocimiento histórico y funcional del sistema; aporta documentación y un bosquejo de rediseño (configuración/administración). A entrevistar. |
| Pablo Villanueva | Responsable de consolidar el documento funcional inicial (Fase 1). Postura propia sobre el alcance (distinta a la de Laura). |
| Sebastián Mainero | Conocimiento funcional/técnico. A entrevistar; ya ayudó a Pablo con las HU. |
| Marcelo Moreno | Convocante de la reunión; rol de conducción/arbitraje (señaló que la discusión reinvención vs. reingeniería se adelantó). |
| Víctor Valotto | Asesor metodológico: propuesta IA + DDD, arquitectura, pipeline de construcción. |
| Mati Ganino (no presente) | Técnico con conocimiento del código; apoyará la extracción de reglas de negocio. |

Todos con dominio @unsam.edu.ar (UNSAM desarrolla/mantiene el sistema para el Municipio de San Martín).

## 2. Situación actual del sistema

- **Origen:** nació en agosto 2016 como proyecto de 3 meses; hoy 10 años de capas acumuladas ("Frankenstein", parche sobre parche).
- **Componentes:** back office (gente de la Muni), formulario web, app móvil Android (Expo; portable pero no publicada en iOS). Hay una versión en homologación y una versión "evolucionada".
- **Stack:** Java 21 (backend y formulario, en contenedores). Corre en servidores de la Municipalidad.
- **Integraciones:** sistema mayor municipal (programas y beneficios), guía de trámites, APIs de Google (domicilios, a mejorar), Autenticar (a desacoplar), códigos QR / identificación. Servicios web expuestos a otros sistemas.
- **Exigencias de la Muni:** pentests continuos, versiones actualizadas (Java, base de datos, SDKs), desarrollo seguro; piden adoptar su API propia contra ARCA y ANSES con doble autenticación.
- **Problemas principales:**
  - Caídas bajo alta demanda (inscripciones masivas, reportes grandes).
  - Reportes dinámicos muy complejos por modelo de datos degradado.
  - Administración de usuarios confusa: más de 1.000 roles creados uno a uno (uno por programa/beneficio).
  - Reglas de negocio hardcodeadas, sin motor de reglas.
  - Todo mezclado: configuración, administración, personas, programas y solicitudes.
- **Documentación:** manuales de usuario de alto nivel y specs de evolución parciales. **No hay línea base de requerimientos.**

## 3. Objetivos de la reingeniería

- Rehacer la solución ("tirarlo y empezar de vuelta"), sin replicar los problemas actuales.
- Preservar contratos de los servicios expuestos (no romper consumidores).
- Separar dominios: configuración por institución, administración de beneficios/programas, gestión del ciclo de vida del beneficio, accesos/seguridad, motor de reglas.
- Desacoplar reportes del transaccional (CQRS).
- Mejorar desempeño en picos, seguridad y actualización tecnológica.
- Simplificar roles y el recorrido del administrador.
- Evaluar reutilizar pantallas ya rehechas con tecnología actual.

## 4. Decisiones y acuerdos

- Consenso general: reinvención más que refactorización (alcance exacto **no** cerrado).
- Secuencia de trabajo en fases: 1) consolidar documentación funcional; 2) atributos de calidad y RNF; 3) diseño y arquitectura; 4) codificación asistida por IA. (La propuesta de Víctor tiene 5 etapas, con DDD y estrategia constructiva como etapas propias.)
- Pipeline de construcción propuesto: HU → especificación → plan → código → pruebas unitarias/integración → validación de calidad → documentación, con puntos de verificación humana.
- Event Storming sugerido como técnica complementaria (no confirmado).

## 5. Pendientes (acciones)

| Acción | Responsable | Estado conocido |
|---|---|---|
| Compartir documentación existente | Laura | Hecho (Pablo trabajó sobre ella) |
| Consolidar documento funcional inicial, entrevistando a Laura, Mariela y Seba | Pablo | Avance: el 10/12 Pablo envió a Víctor "Historias de usuario – Para empezar..." (incompleto, pide revisión). Víctor respondió que lo revisa. |
| Enviar skill/prompt de resumen funcional desde voz | Víctor | Sin confirmar |
| Evaluar cómo guiar a Claude sobre el código para extraer reglas | Pablo + Mati Ganino | Sin confirmar |
| Explorar Claude sobre el ambiente preproductivo para extraer casos de uso | Pablo | Sin confirmar |
| Coordinar reunión de intercambio (Laura, Mariela, Pablo, Sebastián) | — | Pendiente |
| Presentar componentes y alternativas (cloud, diseño, arquitectura, codificación, documentación) | Víctor | Pendiente |
| Inventariar integraciones, autenticación, QR y servicios expuestos | — | Sin responsable |
| Revisar bosquejo de Laura sobre configuración/administración | Laura, Pablo | Después de consolidar requisitos |

## 6. Preguntas abiertas relevantes para el Plan de CM

1. **Alcance:** ¿reemplazo total o evolución parcial? Define qué Ítems de Configuración (IC) heredados entran (pantallas reutilizables, servicios expuestos, esquema de BD).
2. **Línea base funcional:** ¿quién aprueba el documento de Pablo como baseline de requerimientos y con qué criterio? Hoy no existe ninguna.
3. **Contratos de servicios expuestos:** ¿hay especificación versionada (OpenAPI/WSDL)? ¿quién los consume? Deberían ser IC bajo control estricto con política de compatibilidad.
4. **Ambientes:** hay homologación y preproductivo; ¿cuál es la cadena completa (dev → homologación → producción en servidores de la Muni)? ¿Quién despliega en la Muni?
5. **Herramientas:** no se mencionó repositorio, gestor de issues ni CI/CD actuales. Hay que relevarlos.
6. **Artefactos generados por IA:** ¿cómo se versionan especificaciones, planes y código del pipeline? ¿Qué gate humano aprueba cada paso y deja evidencia?
7. **Gestión de cambios con la Muni:** pentests continuos y actualizaciones obligatorias implican un flujo de cambios externo; ¿quién es la contraparte y cómo se aprueba un release?
8. **Convivencia:** ¿el sistema actual sigue recibiendo cambios durante la reingeniería? Si sí, hacen falta dos líneas de CM y una regla para sincronizar reglas de negocio.
9. **Roles de CM:** ¿quién es el responsable de configuración, quién aprueba cambios (CCB) y quién libera versiones? No se definió.
10. **App móvil:** versionado y publicación en tiendas (Android y eventualmente iOS) como parte de las líneas base.
11. **Datos:** estrategia de migración de la BD actual y versionado de esquema (incluyendo el modelo de consulta separado).
12. **DDD / Event Storming:** si se adoptan, cada contexto acotado puede ser una unidad de versionado independiente; conviene decidirlo antes de definir la estructura de repositorios.
