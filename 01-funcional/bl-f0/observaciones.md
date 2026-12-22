# Observaciones para cerrar BL-F0

> Baseline: BL-F0 (relevamiento AS-IS) · Estado documental: operativo · Actualizado: 2026-12-22
> Surgen de la revisión de la versión del 18/12/2026. No modifican las fichas: las resuelven Pablo y los expertos funcionales, y el cambio se hace en la ficha correspondiente.

Columna **Resuelve**: propuesta inicial, a confirmar.

## A. Completitud

| ID | Qué falta | Fichas | Resuelve |
|---|---|---|---|
| OBS-01 | Campo "AS-IS: mantener / cambiar / eliminar" vacío. Escribir siempre una decisión preliminar, aunque sea "Mantener", con una línea de por qué | HU-02, 05, 06, 08, 09, 10, 12, 13, 15, 19, 20, 21, 22.1, 22.2, 22.3, 23, 24, 26, 28, 29, 30 (21 de 32) | Pablo con Laura/Mariela |
| OBS-02 | HU-27 (reglas de consumo) estaba en la versión del 10/12 y no está en esta. ¿Se descartó, se fusionó o se perdió? El concepto de consumo se sigue usando (RN062, RN065) | HU-27 | Pablo |
| OBS-03 | Servicios expuestos sin consumidores ni contrato documentado | servicios-expuestos.md | Pablo con Mati |
| OBS-04 | Integraciones no listadas: API municipal contra ARCA/ANSES (mencionada el 03/12), servidor de correo, proveedor de notificaciones. Aclarar el rol de Autenticar: figura como "formulario web" y HU-31 dice que la autenticación es contra la base propia | integraciones.md, HU-07, HU-31 | Pablo con Mati |
| OBS-05 | Términos usados sin definición: Actividad, Categoría, Subcategoría, Consumo, Coordinador, Lugar (¿es Sede?), Registro, Propiedades específicas, Relacionados, Usuario básico | glosario.md | Laura/Mariela |
| OBS-06 | Sin ficha: ciclo de vida del beneficio otorgado (baja, suspensión, cambio de sede o nivel; RN014 dice que no se pueden modificar) | — | Pablo con Laura/Mariela |
| OBS-07 | Sin ficha: completar los datos de asistentes no inscriptos (pregunta abierta repetida) | HU-06, HU-30 | Pablo |

## B. Contradicciones entre reglas

| ID | Reglas | Pregunta | Resuelve |
|---|---|---|---|
| OBS-08 | RN053 (HU-24) vs RN083 (HU-13) | ¿Las notificaciones son push o internas de la app? Una dice "exclusivamente push" y la otra "no generan alertas push" | Pablo |
| OBS-09 | RN016, RN030, RN058, RN077 | ¿Dónde vive el cupo: en sede y horario, en el beneficio habilitado para la app o en el beneficio? ¿Son cupos distintos? | Laura/Mariela |
| OBS-10 | RN017 vs RN078 | El doble registro es anual y configurable en el backoffice, y absoluto en la app. ¿Es así hoy? | Laura/Mariela |
| OBS-11 | RN007 vs RN071 | Latitud y longitud obligatorias en el alta, pero el formulario web permite solo barrio. ¿Qué pasa al aprobar esa preinscripción? | Pablo |
| OBS-12 | RN043, RN060, RN067, RN080, RN081 | Hay tres QR (identidad, beneficio, acceso). ¿Cuál se manda en cada caso y para qué sirve cada uno? | Pablo |
| OBS-13 | RN044 (HU-20) vs HU-18 | HU-18 marca los roles R_ como "Cambiar"; HU-20 no tiene marca. Unificar la decisión | Pablo |
| OBS-14 | HU-07 | Propone "incluir una declaración jurada", pero la versión del 10/12 la describía como checkbox obligatorio existente. ¿Existe hoy? | Pablo |
| OBS-15 | RN026 | Dice "6 secciones encadenadas" y enumera 9 ítems | Pablo |

## C. Para marcar, sin resolver ahora

| ID | Qué | Por qué |
|---|---|---|
| OBS-16 | RN069: el formulario público precarga datos personales y domicilio con solo ingresar un DNI | Riesgo de privacidad (Ley 25.326). Marcarlo en la ficha; se trata en BL-Q1 y en el TO-BE |
| OBS-17 | RN033, RN034, RN049, RN050, RN051 ("no cerrar la ventana", "una importación a la vez") y RN052 ("valor mal escrito deja inoperativa la función") | Son limitaciones del sistema actual, no reglas de negocio. Marcarlas como "restricción actual" |
| OBS-18 | HU-31: bloqueo tras 3 intentos, reCAPTCHA, tiempo de sesión | Aclarar si es comportamiento actual o deseado |

## D. Resuelto en la conversión

| ID | Qué | Cómo |
|---|---|---|
| OBS-19 | La definición de Vigencia quedó unida al título "Mejoras / ideas generales" | Se ubicó en el glosario, sin cambiar su texto |
