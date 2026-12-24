# Propuesta de atributos de calidad — Reingeniería de Beneficiarios

> Estado documental: **superseded** el 2026-12-24 por la [propuesta por atributo](../propuesta/README.md). Se conserva como registro; los IDs se mantienen en la versión nueva.
> Estado anterior: borrador · Propuesta para la sesión de calidad. No es `atributos-calidad.md` ni BL-Q1
> Fase: 2 de la Base Operativa (skill atributos-calidad, preparación de las fases 1 y 3)
> Basado en: [BL-F0 v0.1](../../01-funcional/bl-f0/README.md) (relevamiento de Pablo del 18/12/2026) · [resumen de la reunión del 03/12/2026](../../00-contexto/2026-12-03_resumen-reunion-inicial.md). Todavía no existen `requerimientos-funcionales.md` ni `descubrimiento-dominio.md`.
> Participantes previstos: PO: Marcelo Moreno (propuesto), con aporte de Laura Schaller y Mariela Schafer · Arquitecto: **a definir** (IA-01)
> Última actualización: 2026-12-22

## Cómo leer este documento

Es material para que la sesión con el PO y el arquitecto se dedique a decidir y no a descubrir. Sigue las reglas del skill:

- **Las medidas no se proponen.** Todas están "Abiertas". En su lugar, cada escenario trae la pregunta para el PO (qué es aceptable) y la pregunta para el arquitecto (qué se puede garantizar).
- **La prioridad no se asigna acá.** Se decide en la sesión (fase 2 del skill).
- **Cada dato tiene origen.** "Documento" es una cita de BL-F0; "Reunión", del 03/12; "Análisis" es una propuesta nuestra que no salió de ninguna de las dos fuentes y hay que confirmar o descartar.
- Los IDs con **C** (RNF-C, ESC-B, RES-C, CP-C) son provisorios. En `atributos-calidad.md` se asignan los definitivos (RNF-NN, ESC-NN, RES-NN, CP-NN).

## 1. Contexto de calidad

- **Tipo de sistema:** interactivo, con tres canales: backoffice web, formulario web público y app móvil Android (BL-F0). Integrado con sistemas municipales y externos (`integraciones.md`). Hoy corre en servidores de la Municipalidad (Reunión).
- **Normas o regulaciones aplicables:** se menciona "protección de datos personales" (HU-01) y la Muni exige pentests continuos, versiones actualizadas y desarrollo seguro (Reunión). **Norma específica y qué exige: No definido** (IA-03).
- **Consecuencia de una falla:** **No definido** (IA-02).

## 2. Atributos candidatos

Los ocho primeros son los sugeridos para empezar la sesión, porque tienen más evidencia o más riesgo. Los demás se presentan para confirmar o descartar.

| ID | Atributo | ISO/IEC 25010:2023 | Situación que lo ilustra | Origen |
|---|---|---|---|---|
| RNF-C01 | Rendimiento y escalabilidad en picos | Eficiencia de desempeño | Apertura de inscripción de la colonia de vacaciones | Documento: HU-03 "Debe soportar grandes volúmenes / picos de demanda. Ej.: colonia de vacaciones en verano. En esas situaciones actualmente funciona lento."; HU-07 "Soportar alta concurrencia". Reunión: caídas bajo alta demanda |
| RNF-C02 | Rendimiento de reportes | Eficiencia de desempeño | Generar el reporte de Campos Dinámicos | Documento: HU-17 "El reporte de Campos Dinámicos es muy lento"; HU-05 "Suele demorar". Reunión: reportes grandes |
| RNF-C03 | Seguridad de la información (*security*) | Seguridad | Intentos de acceso no autorizado al backoffice | Documento: HU-31 (2FA, bloqueo tras 3 intentos, reCAPTCHA, tiempo de sesión); HU-18 "La autenticación es contra la base propia". Reunión: pentests, API ARCA/ANSES con doble autenticación |
| RNF-C04 | Privacidad y protección de datos | Seguridad (confidencialidad) | Alguien consulta datos de un tercero en el formulario público | Documento: HU-01 "Protección de datos personales"; RN069. Análisis: RN069 como riesgo (OBS-16) |
| RNF-C05 | Disponibilidad | Fiabilidad | El sistema no responde durante una inscripción abierta | Análisis (BL-F0 no la menciona). Reunión: caídas en picos |
| RNF-C06 | Resiliencia ante fallas de integraciones | Fiabilidad | El padrón, Major o la Guía de Trámites no responden | Documento: RN006 (contingencia del padrón). Análisis: extenderlo a las demás integraciones |
| RNF-C07 | Compatibilidad de los servicios expuestos | Compatibilidad | Una versión nueva cambia `estadoBeneficios` | Documento: `servicios-expuestos.md`. Reunión: "no se pueden romper" |
| RNF-C08 | Operación sin conexión de la app del coordinador | Fiabilidad | El coordinador toma asistencia en una sede sin señal | Documento: HU-06 "Sincronización online y offline" |
| RNF-C09 | Auditabilidad | Seguridad (responsabilidad) | Saber quién cambió el beneficio de una persona | Documento: HU-25, RN057 |
| RNF-C10 | Usabilidad | Capacidad de interacción | Configurar un beneficio nuevo | Documento: HU-04 "más de 40 campos… al usuario le resulta complejo identificar qué está llenando y para qué" |
| RNF-C11 | Accesibilidad | Capacidad de interacción | Un vecino con baja visión usa el formulario o la app | Análisis |
| RNF-C12 | Mantenibilidad de las reglas de negocio | Mantenibilidad | Agregar una condición nueva a un beneficio sin programar | Documento: HU-04 (pregunta sobre un motor de reglas). Reunión: reglas hardcodeadas |
| RNF-C13 | Observabilidad | Transversal | Un parámetro mal configurado deja de funcionar sin aviso | Documento: RN052 "sin emitir un mensaje de error claro" |
| RNF-C14 | Flexibilidad: multi-cliente y plataformas | Flexibilidad | Usar el sistema en otro municipio, o la app en iOS | Documento: `mejoras-generales.md` ("Escalabilidad / multi cliente", "identidad visual configurable", "hoy es solo Android") |
| RNF-C15 | Capacidad de almacenamiento | Eficiencia de desempeño (capacidad) | Crecimiento de los adjuntos | Documento: HU-01 "Los archivos almacenados en la base de datos hacen que sea una base muy grande" |
| RNF-C16 | Procesos masivos | Eficiencia de desempeño | Importar un CSV grande de destinatarios | Documento: RN033, RN034, RN049–RN051; HU-22.1 "sin vista previa" |
| RNF-C17 | Testabilidad | Mantenibilidad | Verificar que una regla sigue igual después de un cambio | Análisis: la Base Operativa prevé construcción asistida por IA con tests y tests de contrato |

## 3. Escenarios en borrador

Las partes que trae el documento se citan con su origen. Lo que falta dice "No definido". Todas las medidas están abiertas.

### RNF-C01 — Rendimiento y escalabilidad en picos

**ESC-B01 — Pico de preinscripciones por el formulario web**
- **Aplica a:** HU-07
- **Fuente del estímulo:** ciudadanos que usan el formulario web público (HU-07)
- **Estímulo:** muchas preinscripciones simultáneas al abrirse un beneficio de alta demanda, como la colonia de vacaciones (HU-03, HU-07)
- **Artefacto:** preinscripción desde el formulario web
- **Entorno:** pico de demanda. Volumen: **No definido**
- **Respuesta:** registra la preinscripción y le da el comprobante al ciudadano (RN091); envía el mail si corresponde (RN072)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuánto puede esperar una persona la confirmación antes de considerar que el sistema falló?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿cuántas preinscripciones por minuto soporta hoy la infraestructura municipal, y qué pasó en el último pico?
  - *Medida acordada:* Abierta

**ESC-B02 — Aprobación masiva durante el pico**
- **Aplica a:** HU-03
- **Fuente del estímulo:** operador (Asistente, Asistente administrador o Administrador)
- **Estímulo:** ejecuta "Aprobar seleccionados" sobre un lote grande de preinscripciones
- **Artefacto:** aprobación de preinscripciones
- **Entorno:** pico de demanda (HU-03). Tamaño del lote: **No definido**
- **Respuesta:** aprueba las válidas y deja en "Error" las fallidas, sin frenar el resto (HU-03, excepciones)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuántas solicitudes se aprueban de una vez y en cuánto tiempo tendría que terminar?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿cuánto tarda hoy un lote típico?
  - *Medida acordada:* Abierta

### RNF-C02 — Rendimiento de reportes

**ESC-B03 — Reporte de Campos Dinámicos**
- **Aplica a:** HU-17
- **Fuente del estímulo:** operador o Administrador
- **Estímulo:** genera el reporte de Campos Dinámicos de un beneficio (con el filtro mínimo de RN036)
- **Artefacto:** consultas y reportes
- **Entorno:** **No definido** (cantidad de registros del beneficio; si coincide con un pico de inscripción)
- **Respuesta:** muestra los resultados y permite exportarlos a Excel (HU-17)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuánto es razonable esperar este reporte para el beneficio más grande?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿cuánto tarda hoy y con cuántos registros?
  - *Medida acordada:* Abierta

### RNF-C03 — Seguridad de la información (*security*)

**ESC-B04 — Intentos repetidos de inicio de sesión**
- **Aplica a:** HU-31
- **Fuente del estímulo:** persona no autorizada que prueba credenciales
- **Estímulo:** intentos fallidos consecutivos de inicio de sesión en el backoffice
- **Artefacto:** inicio de sesión del backoffice
- **Entorno:** operación normal
- **Respuesta:** bloquea temporalmente el acceso de esa cuenta. HU-31 menciona "bloqueo tras 3 intentos por 2 minutos"; **no se sabe si es el comportamiento actual o el deseado** (IA-04)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuántos intentos y cuánto bloqueo son aceptables para los operadores?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿qué exige la Muni en sus pentests?
  - *Medida acordada:* Abierta

### RNF-C04 — Privacidad y protección de datos

**ESC-B05 — Consulta de datos de un tercero en el formulario público**
- **Aplica a:** HU-07 (RN069)
- **Fuente del estímulo:** cualquier persona que usa el formulario web público
- **Estímulo:** ingresa el tipo y número de documento de otra persona
- **Artefacto:** formulario web público
- **Entorno:** operación normal
- **Respuesta:** **No definido.** Hoy precarga datos personales y domicilio (RN069); la respuesta deseada la tienen que definir el PO y quien corresponda en la Muni
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿qué datos de una persona existente puede ver quien completa el formulario?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿qué mecanismo de verificación de identidad está disponible (por ejemplo Autenticar)?
  - *Medida acordada:* Abierta

### RNF-C05 — Disponibilidad

**ESC-B06 — Disponibilidad durante una inscripción abierta**
- **Aplica a:** sistema completo
- **Fuente del estímulo:** ciudadanos y operadores
- **Estímulo:** solicitudes durante un período de inscripción abierto
- **Artefacto:** sistema completo
- **Entorno:** **No definido** (¿cuáles son los períodos críticos del año?)
- **Respuesta:** atiende las solicitudes
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuánto tiempo sin servicio es tolerable en un período crítico y fuera de él? ¿Qué ventana de mantenimiento es aceptable?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿qué disponibilidad puede garantizar la infraestructura municipal?
  - *Medida acordada:* Abierta

### RNF-C06 — Resiliencia ante fallas de integraciones

**ESC-B07 — El padrón no responde durante un alta**
- **Aplica a:** HU-01
- **Fuente del estímulo:** servicio de padrón municipal
- **Estímulo:** no responde o responde con error
- **Artefacto:** alta de destinatario
- **Entorno:** dependencia externa caída
- **Respuesta:** informa la situación sin bloquear y habilita la carga manual (RN006)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuánto puede esperar el operador antes de pasar a carga manual?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿cuál es el tiempo de respuesta normal del padrón y con qué frecuencia falla?
  - *Medida acordada:* Abierta

### RNF-C07 — Compatibilidad de los servicios expuestos

**ESC-B08 — Versión nueva con consumidores existentes**
- **Aplica a:** `estadoBeneficios`, `GetBeneficiosCapacitacion`
- **Fuente del estímulo:** equipo de desarrollo
- **Estímulo:** se despliega una versión nueva del sistema
- **Artefacto:** servicios expuestos
- **Entorno:** consumidores actuales en producción. Quiénes son: **No definido** (OBS-03)
- **Respuesta:** los consumidores siguen funcionando sin cambios de su lado
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿se puede acordar con los consumidores un período de convivencia de versiones?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿existe especificación del contrato para verificarlo automáticamente?
  - *Medida acordada:* Abierta

### RNF-C08 — Operación sin conexión de la app del coordinador

**ESC-B09 — Asistencia sin conectividad**
- **Aplica a:** HU-06
- **Fuente del estímulo:** coordinador
- **Estímulo:** registra asistencia sin conexión a internet
- **Artefacto:** app móvil, registro de asistencia
- **Entorno:** sin conectividad en la sede
- **Respuesta:** guarda el registro y lo sincroniza al recuperar la conexión. Se desprende de HU-06 "Sincronización online y offline"; **a confirmar**
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿cuánto tiempo puede estar un coordinador sin conexión y cuántos registros puede acumular?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿cómo se controla el cupo (RN064) si dos coordinadores registran sin conexión al mismo tiempo?
  - *Medida acordada:* Abierta

Los candidatos RNF-C09 a RNF-C17 no tienen escenario todavía: se arman en la sesión si quedan con prioridad Alta o Media.

## 4. Restricciones candidatas

| ID | Tipo | Restricción | Origen |
|---|---|---|---|
| RES-C01 | Normativa o contractual | La Municipalidad exige pentests continuos y desarrollo seguro | Reunión |
| RES-C02 | Normativa o contractual | Versiones actualizadas de lenguaje, base de datos y SDKs | Reunión |
| RES-C03 | Técnica | El sistema corre en servidores de la Municipalidad | Reunión. A confirmar si sigue siendo así en el sistema nuevo |
| RES-C04 | Técnica | Uso de la API propia de la Muni contra ARCA y ANSES, con doble autenticación | Reunión |
| RES-C05 | Técnica o contractual | Los servicios expuestos no se pueden romper | Reunión; `servicios-expuestos.md` |

Restricciones de recursos (presupuesto de infraestructura, plazos, tamaño del equipo): **No definido**.

## 5. Tensiones para discutir

Son tensiones que surgen del análisis. La decisión es del PO y del arquitecto.

| ID | Atributos en tensión | Tensión |
|---|---|---|
| CP-C01 | RNF-C04 Privacidad vs RNF-C10 Usabilidad | No precargar datos por DNI (RN069) hace más larga la carga para el vecino que ya está registrado |
| CP-C02 | RNF-C03 Seguridad vs RNF-C01 / RNF-C11 | 2FA y reCAPTCHA en el formulario público agregan fricción y pueden afectar la accesibilidad en el pico |
| CP-C03 | RNF-C08 Operación sin conexión vs control de cupo | Con registros sin conexión, el cupo (RN064) puede quedar excedido hasta sincronizar |
| CP-C04 | RNF-C14 Multi-cliente vs RNF-C12 / plazos | Diseñar para varios municipios desde el inicio agrega complejidad que hay que justificar |

## 6. Ítems abiertos

| ID | Qué quedó abierto | Qué falta | Quién podría resolverlo | Estado |
|---|---|---|---|---|
| IA-01 | Perspectiva del arquitecto | Identificar quién conoce la arquitectura y la infraestructura de la aplicación actual | Marcelo | Abierto |
| IA-02 | Consecuencia de una falla | Qué es lo peor que pasa si el sistema falla (molestia, pérdida de datos, daño a personas) | PO | Abierto |
| IA-03 | Normas aplicables | Qué norma de datos personales u otra aplica y qué exige concretamente | PO y Muni | Abierto |
| IA-04 | HU-31 | Si el bloqueo tras 3 intentos y el reCAPTCHA son comportamiento actual o deseado | Pablo | Abierto |
| IA-05 | ESC-B07 | Si el mismo comportamiento ante fallas aplica a Major, Guía de Trámites, Google Maps y Autenticar | Arquitecto | Abierto |
| IA-06 | RNF-C14 | Si multi-cliente entra en el alcance (decisión de alcance, no de calidad) | Marcelo | Abierto |

## 7. Pedido de datos

Sin estos datos, en la sesión nadie va a poder dar medidas con fundamento. Conviene pedirlos ya, porque tardan en llegar.

| # | Dato | Para | A quién |
|---|---|---|---|
| D1 | Preinscripciones por hora en la apertura de la última colonia de vacaciones y de otros picos | ESC-B01 | Quien tenga acceso a logs y base actual |
| D2 | Usuarios concurrentes máximos en backoffice y formulario | ESC-B01, ESC-B06 | Ídem |
| D3 | Tamaño típico de lote en "Aprobar seleccionados" y cuánto tarda hoy | ESC-B02 | Ídem y operadores |
| D4 | Tiempo actual del reporte de Campos Dinámicos y registros del beneficio más grande | ESC-B03 | Ídem |
| D5 | Caídas o indisponibilidad del último año: cuándo, cuánto duraron, causa | ESC-B06 | Ídem y Muni |
| D6 | Volumen de la base y de los adjuntos, y crecimiento anual | RNF-C15 | Ídem |
| D7 | Último informe de pentest y requisitos de desarrollo seguro de la Muni | ESC-B04, RES-C01 | Muni |
| D8 | Consumidores de los servicios expuestos y especificación de cada contrato | ESC-B08 | Ídem y Muni |
| D9 | Frecuencia de fallas y tiempos de respuesta del padrón, Major y Guía de Trámites | ESC-B07 | Ídem |
| D10 | Conectividad en las sedes donde se toma asistencia | ESC-B09 | Coordinadores |
| D11 | Infraestructura disponible en los servidores municipales (capacidad, base de datos, balanceo) | Factibilidad en general | Muni |

## 8. Próximos pasos

1. Definir el arquitecto (IA-01) y lanzar el pedido de datos (§7).
2. Sesión con PO y arquitecto, fases 2 a 5 del skill: confirmar candidatos, priorizar, completar escenarios con medidas, restricciones y compromisos.
3. Escribir `atributos-calidad.md` en este directorio. Se valida como BL-Q1 según el gate de la Base Operativa (Marcelo y el arquitecto), después de la elicitación de requerimientos de la fase 1d.
