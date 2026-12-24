---
id: RNF-C03
atributo: Seguridad de la información (security)
iso_25010_2023: Seguridad (confidencialidad, integridad, autenticidad)
clasificacion_propuesta: Crítico
prioridad_confirmada: ""
impacto_arquitectura_propuesto: Alto
impacto_arquitectura_confirmado: ""
candidato_driver: Sí
estado_documental: borrador
validacion: pendiente
actualizado: 2026-12-24
---

# RNF-C03 — Seguridad de la información (security)

> Propuesta para la sesión de calidad · Estado documental: borrador · Validación: pendiente · [Volver a la matriz](README.md)

Solo las personas autorizadas acceden al sistema y a los datos de los programas que les corresponden.

## Clasificación

| Campo | Propuesta | Confirmado en la sesión |
|---|---|---|
| Clasificación | **Crítico** | _(a completar por el PO)_ |
| Impacto en la arquitectura | **Alto** | _(a completar por el arquitecto)_ |
| Candidato a driver | **Sí** | _(se deriva de los dos anteriores)_ |

- **Por qué Crítico:** La Municipalidad exige pentests continuos y desarrollo seguro (RES-C01). Un sistema que no pasa el pentest no se puede poner en producción.
- **Por qué impacto Alto:** Define la autenticación (propia, Autenticar, 2FA, usuario único app y backoffice) y el modelo de autorización, que hoy tiene unos 1.361 roles (RN044). Rehacerlo después es caro.

## Evidencia

- HU-31: autenticación contra base propia (RN086); "Seguridad: bloqueo tras 3 intentos por 2 minutos, reCAPTCHA, tiempo de sesión"; cambiar a un estándar e incorporar 2FA; usuario único para app y backoffice.
- HU-20: RN044 (un rol R_ por programa, aprox. 1.361 roles) y RN046 (los operadores solo ven los programas de sus roles).
- Reunión 03/12: pentests continuos, desarrollo seguro, API de la Muni contra ARCA y ANSES con doble autenticación; más de 1.000 roles creados uno a uno.

## Escenarios

Formato de seis partes del SEI. Las medidas no se proponen: quedan abiertas hasta la sesión.

### ESC-B04 — Intentos repetidos de inicio de sesión

- **Origen:** Rescatado. HU-31. Ya estaba en la propuesta del 22/12.
- **Aplica a:** HU-31
- **Fuente del estímulo:** Persona no autorizada que prueba credenciales
- **Estímulo:** Intentos fallidos consecutivos de inicio de sesión en el backoffice
- **Artefacto:** Inicio de sesión del backoffice
- **Entorno:** Operación normal
- **Respuesta:** Bloquea temporalmente el acceso de esa cuenta. HU-31 menciona "bloqueo tras 3 intentos por 2 minutos"; **no se sabe si es el comportamiento actual o el deseado** (IA-04)
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Cuántos intentos y cuánto bloqueo son aceptables para los operadores?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿Qué exige la Muni en sus pentests?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

### ESC-B11 — Operador que intenta ver un programa fuera de su alcance

- **Origen:** Rescatado. HU-20, RN046 (efecto de alcance) y RN089 (carga de alcance según rol).
- **Aplica a:** HU-20, HU-31
- **Fuente del estímulo:** Operador autenticado con roles de otros programas
- **Estímulo:** Pide ver los inscriptos de un beneficio que no está vinculado a sus roles (desde la interfaz o llamando al servicio directamente)
- **Artefacto:** Backoffice, consulta de beneficios y preinscripciones
- **Entorno:** Operación normal
- **Respuesta:** Niega el acceso y no expone datos del beneficio (RN046). **No definido** si además se registra el intento
- **Medida de la respuesta:**
  - *Expectativa PO:* Sin validar. Pregunta: ¿Hay casos legítimos de acceso cruzado (por ejemplo, un supervisor de área) que el modelo actual resuelve creando roles?
  - *Factibilidad arquitecto:* Sin validar. Pregunta: ¿El alcance se controla hoy solo en la interfaz o también en el servidor? ¿Qué encontraron los últimos pentests?
  - *Medida acordada:* Abierta
- **Validación del escenario:** pendiente

## Datos que necesita

- **D7** — Último informe de pentest y requisitos de desarrollo seguro de la Muni

## Tensiones e ítems abiertos relacionados

- **CP-C02** (RNF-C03 Seguridad vs RNF-C01 / RNF-C11): 2FA y reCAPTCHA en el formulario público agregan fricción y pueden afectar la accesibilidad en el pico
- **IA-04** (HU-31): Si el bloqueo tras 3 intentos y el reCAPTCHA son comportamiento actual o deseado

Detalle en [contexto-y-restricciones.md](contexto-y-restricciones.md).
