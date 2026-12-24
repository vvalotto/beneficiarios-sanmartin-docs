# Contexto, restricciones y pendientes de la propuesta de calidad

> Estado documental: borrador · Parte de la [propuesta por atributo](README.md) · Última actualización: 2026-12-24

## 1. Contexto de calidad

- **Tipo de sistema:** interactivo, con tres canales: backoffice web, formulario web público y app móvil Android (BL-F0). Integrado con sistemas municipales y externos (`integraciones.md`). Hoy corre en servidores de la Municipalidad (Reunión).
- **Normas o regulaciones aplicables:** se menciona "protección de datos personales" (HU-01) y la Muni exige pentests continuos, versiones actualizadas y desarrollo seguro (Reunión). **Norma específica y qué exige: No definido** (IA-03).
- **Consecuencia de una falla:** **No definido** (IA-02).

## 2. Restricciones candidatas

| ID | Tipo | Restricción | Origen |
|---|---|---|---|
| RES-C01 | Normativa o contractual | La Municipalidad exige pentests continuos y desarrollo seguro | Reunión |
| RES-C02 | Normativa o contractual | Versiones actualizadas de lenguaje, base de datos y SDKs | Reunión |
| RES-C03 | Técnica | El sistema corre en servidores de la Municipalidad | Reunión. A confirmar si sigue siendo así en el sistema nuevo |
| RES-C04 | Técnica | Uso de la API propia de la Muni contra ARCA y ANSES, con doble autenticación | Reunión |
| RES-C05 | Técnica o contractual | Los servicios expuestos no se pueden romper | Reunión; `servicios-expuestos.md` |

Restricciones de recursos (presupuesto de infraestructura, plazos, tamaño del equipo): **No definido**.

## 3. Tensiones para discutir

Surgen del análisis. La decisión es del PO y del arquitecto.

| ID | Atributos en tensión | Tensión |
|---|---|---|
| CP-C01 | RNF-C04 Privacidad vs RNF-C10 Usabilidad | No precargar datos por DNI (RN069) hace más larga la carga para el vecino que ya está registrado |
| CP-C02 | RNF-C03 Seguridad vs RNF-C01 / RNF-C11 | 2FA y reCAPTCHA en el formulario público agregan fricción y pueden afectar la accesibilidad en el pico |
| CP-C03 | RNF-C08 Operación sin conexión vs control de cupo (RN064) | Con registros sin conexión, el cupo puede quedar excedido hasta sincronizar |
| CP-C04 | RNF-C14 Multi-cliente vs RNF-C12 / plazos | Diseñar para varios municipios desde el inicio agrega complejidad que hay que justificar |
| CP-C05 | RNF-C01 Picos vs RNF-C02 Reportes | Si reportes e inscripción comparten recursos, uno degrada al otro. Separarlos (CQRS, propuesto en la reunión) cuesta complejidad y consistencia diferida en los reportes |

## 4. Ítems abiertos

| ID | Qué quedó abierto | Qué falta | Quién podría resolverlo | Estado |
|---|---|---|---|---|
| IA-01 | Perspectiva del arquitecto | Identificar quién conoce la arquitectura y la infraestructura de la aplicación actual | Marcelo | Abierto |
| IA-02 | Consecuencia de una falla | Qué es lo peor que pasa si el sistema falla (molestia, pérdida de datos, daño a personas) | PO | Abierto |
| IA-03 | Normas aplicables | Qué norma de datos personales u otra aplica y qué exige concretamente | PO y Muni | Abierto |
| IA-04 | HU-31 | Si el bloqueo tras 3 intentos y el reCAPTCHA son comportamiento actual o deseado | Pablo | Abierto |
| IA-05 | ESC-B07, ESC-B14 | Si el mismo comportamiento ante fallas aplica a Major, Guía de Trámites, Google Maps y Autenticar | Arquitecto | Abierto |
| IA-06 | RNF-C14 | Si multi-cliente entra en el alcance (decisión de alcance, no de calidad) | Marcelo | Abierto |
| IA-07 | RNF-C11 | Si alguna norma de accesibilidad aplica al formulario y a la app municipales | PO y Muni | Abierto |
| IA-08 | Clasificación | Se proponen cuatro atributos Críticos; el skill recomienda dos o tres de prioridad Alta. Hay que elegir | PO | Abierto |

## 5. Pedido de datos

Sin estos datos, en la sesión nadie va a poder dar medidas con fundamento. Conviene pedirlos ya, porque tardan en llegar.

| # | Dato | Para | A quién |
|---|---|---|---|
| D1 | Preinscripciones por hora en la apertura de la última colonia de vacaciones y de otros picos | RNF-C01 | Quien tenga acceso a logs y base actual |
| D2 | Usuarios concurrentes máximos en backoffice y formulario | RNF-C01 | Ídem |
| D3 | Tamaño típico de lote en "Aprobar seleccionados" y cuánto tarda hoy | RNF-C01 | Ídem y operadores |
| D4 | Tiempo actual del reporte de Campos Dinámicos y registros del beneficio más grande | RNF-C02 | Ídem |
| D5 | Caídas o indisponibilidad del último año: cuándo, cuánto duraron, causa | RNF-C02, RNF-C05, RNF-C13 | Ídem y Muni |
| D6 | Volumen de la base, de los adjuntos y de la auditoría, y crecimiento anual | RNF-C09, RNF-C15 | Ídem |
| D7 | Último informe de pentest y requisitos de desarrollo seguro de la Muni | RNF-C03, RNF-C04 | Muni |
| D8 | Consumidores de los servicios expuestos y especificación de cada contrato | RNF-C07 | Ídem y Muni |
| D9 | Frecuencia de fallas y tiempos de respuesta del padrón, Major y Guía de Trámites | RNF-C06 | Ídem |
| D10 | Conectividad en las sedes donde se toma asistencia | RNF-C08 | Coordinadores |
| D11 | Infraestructura disponible en los servidores municipales (capacidad, base de datos, balanceo) | RNF-C01, RNF-C05 | Muni |
| D12 | Tiempo que lleva configurar un beneficio y errores de configuración frecuentes | RNF-C10 | Laura, Mariela y operadores |
| D13 | Frecuencia con que se piden condiciones nuevas en los beneficios y cuánto se tarda hoy en implementarlas | RNF-C12 | Equipo de desarrollo actual |
| D14 | Tamaño típico y máximo de los archivos de importación y cuánto tardan | RNF-C16 | Operadores y equipo actual |
| D15 | Tests automáticos existentes en el sistema actual y su cobertura | RNF-C17 | Equipo de desarrollo actual |
