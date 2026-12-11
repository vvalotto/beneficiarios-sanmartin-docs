# Análisis del borrador de Historias de Usuario (Pablo, 10/12)

> Estado documental: evidencia
> Conservado como evidencia de: revisión del borrador de historias de usuario de Pablo Villanueva (10/12/2026)
> Autor: Víctor Valotto · Última actualización: 2026-12-11

## Veredicto

El documento va encaminado en formato, pero hoy es un **inventario del sistema actual (AS-IS)** escrito como historias, no todavía una especificación de lo que debe hacer el sistema nuevo. Sirve como insumo de altísimo valor; no está en condiciones de ser línea base.

A la pregunta concreta de Pablo ("¿la estructura y las secciones están bien o hay que reformularlo?"): la plantilla por historia está bien y conviene conservarla. Lo que hay que reformular es el **marco alrededor de las historias**: un glosario, un catálogo único de reglas, la separación entre regla de negocio y comportamiento heredado, y metadatos de trazabilidad (origen, estado, prioridad).

## Qué cubre el documento

El archivo es "HISTORIAS - completo (HU-01 a HU-28).docx", adjunto al mail del 10/12. Tiene 28 historias agrupadas por actor, armadas con la documentación existente, IA y aportes de Sebastián.

| Actor | Historias | Capacidades cubiertas |
| --- | --- | --- |
| Asistente / Asistente administrador / Administrador (backoffice) | HU-01 a 05, HU-17 a 28 | Alta de destinatario, registro de beneficio, aprobación de preinscripciones, configuración de beneficios, metas y presupuesto, reportes, usuarios, roles, catálogos, importadores, parámetros, notificaciones, auditoría, configuración para la app, reglas de consumo |
| Coordinador (app) | HU-06, 15, 16 | Registro de asistencia (manual, QR, código de barras, DNI), consulta de beneficios y actividades |
| Ciudadano (formulario web) | HU-07 | Preinscripción pública |
| Usuario de la app (básico / beneficiario) | HU-08 a 14 | Registro e ingreso, consulta y solicitud de beneficios, QR de identidad, intención de asistencia, notificaciones, perfil y baja |

La cobertura de los tres canales (backoffice, formulario web, app) es amplia para un primer borrador. La numeración no sigue el orden del documento (HU-17 a 28 aparecen entre HU-05 y HU-06), señal de que se fue completando por agregado.

## Calidad de las historias

Hay dos niveles de madurez muy distintos dentro del mismo documento. HU-01 a HU-07 son buenas; HU-08 a HU-28 son esbozos.

| Aspecto | HU-01 a 07 | HU-08 a 28 |
| --- | --- | --- |
| Formato Como/Quiero/Para | Correcto | Correcto |
| Pre y postcondiciones | Presentes | Ausentes en la mayoría |
| Criterios de aceptación | Dado/Cuando/Entonces, con flujos alternativos (ej. padrón caído en HU-01) | Uno o dos criterios genéricos |
| Reglas de negocio | Tablas explícitas (ej. duplicados por DNI y género) | Una o dos líneas, o ninguna |
| Verificabilidad | Alta en general | Baja: 8 historias dicen "a validar contra la aplicación en ejecución" (HU-08, 11, 19, 24, 25, 26, 27, 28) |

Lo mejor del documento:

- Las reglas de duplicados de HU-01 (DNI menor a 10.000.000 con género, sin documento por nombre y fecha) son exactamente el tipo de conocimiento que hoy está enterrado en el código.
- HU-03 describe bien el procesamiento de una aprobación (destinatario, relacionados, beneficio, cierre) y su flujo de error.
- HU-04 deja explícita la estructura Beneficio → Nivel → Sede → Vigencia y sus restricciones.

Problemas de verificabilidad transversales:

- **Los criterios no tienen identificador** (CA-01.1, CA-01.2…). Sin eso no se pueden trazar a pruebas ni referenciar en un cambio.
- **Mucho lenguaje de pantalla y de implementación**: "onBlur", "resalta en rojo", "persistido en la base de datos", "6 secciones encadenadas", "filtrar por Fecha Eliminación = vacío". Eso describe cómo está hecho hoy, no la necesidad.
- **Criterios no medibles o mezclados con RNF**: "procesa la inscripción en menos de un minuto" (HU-03), "puede demorar varios minutos, no cerrar la ventana" (HU-05, HU-22).
- **Sin origen ni estado por historia**: no se sabe qué afirmación sale del manual, cuál de Laura o Sebastián y cuál la infirió la IA. Con un documento armado con IA ese dato es crítico, porque una regla plausible pero inventada se vuelve requisito sin que nadie lo note.
- **Sin prioridad** (MoSCoW o similar): imposible recortar alcance para una primera entrega.

## Huecos, ambigüedades e inconsistencias

### Inconsistencias entre historias

| # | Dónde | Problema |
| --- | --- | --- |
| 1 | HU-01 vs HU-07 / HU-03 | HU-01 exige latitud y longitud obligatorias para una persona; HU-07 permite cargar el domicilio solo por barrio. Una preinscripción web aprobada en HU-03 crearía una persona que no pasa la validación de HU-01. |
| 2 | HU-07 vs HU-03 | El formulario pide solo "Nombre del tutor" (texto); la aprobación "crea al tutor" como persona vinculada. ¿Con qué documento? |
| 3 | HU-07 vs HU-04 | El formulario público no incluye propiedades específicas, documentos adjuntos, rango de edad, cupo ni control de doble registro, que HU-04 dice que se exigen al preinscribirse. |
| 4 | HU-02 / HU-04 vs HU-26 | El cupo vive en la sede/horario (HU-04), pero HU-26 define "su cupo" al habilitar el beneficio para la app. ¿Son dos cupos? ¿Cuál manda? |
| 5 | HU-10, 11, 15, 19, 26 | Aparecen tres QR distintos: de identidad del beneficiario, del beneficio y "de acceso". HU-19 manda "el QR del beneficio" y HU-10 "un QR de identidad" para lo mismo. |
| 6 | HU-08 | El coordinador se da de alta solo desde el backend (precondición) y a la vez puede registrarse y quedar pendiente (CA 4). |
| 7 | HU-18 vs HU-20 | Usuarios y roles se superponen; no queda claro qué es perfil, qué es rol de programa y qué es permiso. |

### Huecos de alcance (sin historia)

- **Servicios expuestos a otros sistemas**: no aparecen, y son lo que la reunión dijo que no se puede romper.
- **Integraciones**: sistema mayor municipal, Autenticar, API municipal contra ARCA/ANSES. Solo están el padrón, Google Maps y la Guía de Trámites, de forma parcial.
- **Ciclo de vida del beneficio otorgado**: baja, suspensión, cambio de sede o nivel, renuncia. HU-02 dice que beneficio, nivel y sede quedan fijos, pero no qué pasa después.
- **Edición de destinatario** y gestión del grupo familiar o relacionados fuera de la aprobación.
- **Importación de asistentes no inscriptos** que genera la app (HU-06 la menciona, ninguna historia la cubre). Tampoco se dice si la app funciona sin conexión.
- **Ingreso y seguridad del backoffice** (autenticación, sesión, 2FA).
- **Configuración por institución**, uno de los dominios que la reunión quiso separar.
- **Estados**: no hay un modelo de estados de la solicitud ni del beneficio (pendiente, error, aprobada, inscripta, consumida, cerrada).

### Ambigüedades de lenguaje

Se usan como sinónimos términos que probablemente no lo son: **programa / beneficio**, **sede / lugar**, **registro / inscripción / otorgamiento**, **destinatario / persona / beneficiario / usuario de la app**, **asistencia / consumo**. Para un enfoque DDD este es el hallazgo más importante: el lenguaje ubicuo todavía no existe.

### Riesgos que el documento no marca

- **Privacidad en HU-07 (escenario 4)**: un formulario público que, con solo tipear un DNI, precarga datos personales y domicilio de una persona existente expone datos de terceros (Ley 25.326). Hay que confirmar si hoy funciona así y, en todo caso, no replicarlo.
- **HU-06**: registrar asistencia con DNI tipeado a mano no verifica identidad. Puede ser aceptable, pero debe ser una decisión explícita.
- **HU-14**: la baja de cuenta borra el acceso pero conserva los datos del backend. Falta la política de retención.

## Relación con los problemas de la reunión del 03/12

El documento describe el sistema actual con fidelidad, incluidos varios de los problemas que la reingeniería quiere eliminar. Si se toma tal cual como requisito, los vuelve a especificar.

| Problema relevado el 03/12 | Qué hace el documento | Lectura |
| --- | --- | --- |
| Más de 1.000 roles, uno por programa | HU-20 especifica el prefijo R\_, la copia de permisos de ROL\_ASISTENTE y "alrededor de 1.361 roles" | Consagra el problema como regla. La necesidad real es una sola: un asistente opera solo sobre los programas (y sedes) asignados. El mecanismo es decisión de diseño. |
| Reglas hardcodeadas, sin motor de reglas | Extrae muchas reglas (duplicados, tipo de control, edades, cupo, consumo) | Muy buen insumo, pero dispersas y repetidas (cupo y doble registro aparecen en HU-02, 04 y 10). Hace falta un catálogo único RN-xx. |
| Todo mezclado (configuración, administración, personas, programas, solicitudes) | Organiza por actor, no por dominio | No ayuda a separar dominios. Agregar una vista por capacidad o subdominio. |
| Caídas en picos, reportes pesados | Aparecen como síntomas: "no cerrar la ventana", "una importación a la vez", "menos de un minuto" | Son restricciones técnicas heredadas. Van a la lista de entrada de la Fase 2 (atributos de calidad), no a los requisitos funcionales. |
| Reportes complejos | HU-17 lista 7 reportes sin campos, filtros ni definiciones | Insuficiente para diseñar un modelo de consulta separado (CQRS). Cada reporte necesita su definición. |
| Servicios expuestos que no se pueden romper | Ausentes | Hueco crítico: son contratos externos y deben inventariarse antes de cualquier baseline. |
| Configuración por institución | Ausente | Sin cubrir. |
| Alcance abierto (reinvención vs reingeniería) | Asume implícitamente replicar el comportamiento actual | El documento toma partido sin que se haya decidido. Conviene explicitarlo. |

Algunos comportamientos descritos parecen parches más que reglas: el estado de aprobación se representa con "Fecha de Eliminación" (HU-03); "Corregir" asigna el primer nivel disponible (HU-03); "un valor mal escrito deja sin funcionar la función, sin mensaje claro" (HU-23) es un defecto, no una regla.

## Implicancias para la primera baseline funcional

La propuesta es no esperar a un documento "terminado": separar dos líneas base con propósitos distintos.

1. **BL-F0, Relevamiento AS-IS.** El documento de Pablo, completado y validado por Laura, Mariela y Sebastián, como registro de lo que hace hoy el sistema. Sirve de referencia para migración, pruebas de regresión y contratos que hay que preservar. No es lo que se va a construir.
2. **BL-F1, Requisitos TO-BE.** Las historias reescritas sobre ese insumo, una vez decidido el alcance (reinvención vs reingeniería). Esta es la que alimenta Fase 2 y Fase 3.

Criterios mínimos para que una historia entre a cualquiera de las dos:

- [ ] ID estable y criterios numerados (HU-xx / CA-xx.n)
- [ ] Origen declarado: manual, entrevista (quién), código, sistema en ejecución o inferido por IA
- [ ] Estado: borrador / validada por usuario clave / aprobada
- [ ] Reglas referenciadas a un catálogo único RN-xx, no redactadas dentro de la historia
- [ ] Cada regla clasificada: regla de negocio, comportamiento heredado a revisar, o restricción técnica (pasa a RNF)
- [ ] Sin notas "a validar" abiertas, o convertidas en preguntas con responsable
- [ ] Prioridad (solo para BL-F1)

Para el Plan de CM esto define tres decisiones pendientes:

- **Formato fuente**: hoy es un .docx por mail. Para versionar y comparar conviene pasarlo a Markdown en `01-funcional/` del repositorio (una historia por archivo o una por capítulo).
- **Quién aprueba** cada baseline. Sigue abierto desde la reunión; para BL-F0 tiene sentido que validen los usuarios clave y apruebe Marcelo.
- **Glosario como ítem de configuración propio**, versionado junto con las historias. En DDD es el primer artefacto que estabiliza; un cambio en un término impacta en todas las historias.

El trabajo pendiente para llegar a BL-F0 es acotado: completar HU-08 a 28, cerrar las 8 notas "a validar" contra el preproductivo, resolver las 7 inconsistencias y sumar las historias faltantes de servicios expuestos e integraciones.

## Devolución sugerida a Pablo

Puntos para la respuesta de Víctor, en el orden en que conviene decirlos:

1. **Va bien encaminado.** La plantilla por historia (Como/Quiero/Para, pre y postcondiciones, criterios Dado/Cuando/Entonces, tabla de reglas) es la correcta. HU-01 a HU-07 son el estándar a seguir para el resto.
2. **Hoy describe el sistema actual.** Eso es valioso, pero hay que marcarlo: es el relevamiento AS-IS, no todavía lo que vamos a construir. Pedirle que no "limpie" lo raro: que lo marque.
3. **Agregar al documento cuatro piezas**, sin cambiar las historias:
   - Glosario al inicio (programa, beneficio, nivel, sede, vigencia, actividad, destinatario, preinscripción, inscripción, registro, consumo).
   - Catálogo único de reglas RN-xx, referenciado desde las historias.
   - En cada historia: origen, estado y criterios numerados.
   - Una etiqueta por regla: negocio / heredado a revisar / restricción técnica.
4. **Sacar el lenguaje de pantalla** (onBlur, colores, cantidad de secciones, nombres de campos de base) o moverlo a una nota "comportamiento actual".
5. **Completar los huecos** con el equipo: servicios expuestos e integraciones (con Mati), ciclo de vida del beneficio, importación de no inscriptos, configuración por institución.
6. **Llevar a la reunión de intercambio** las 7 inconsistencias y el tema de privacidad del formulario público.

Pendiente de decisión de Víctor: si este análisis y el documento original se suben al repositorio (`00-contexto/` o `01-funcional/`).
