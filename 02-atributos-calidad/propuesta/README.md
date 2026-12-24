# Atributos de calidad — propuesta por atributo

> Estado documental: borrador · **Propuesta para la sesión de calidad. No es `atributos-calidad.md` ni BL-Q1**
> Fase: 2 de la Base Operativa (skill atributos-calidad, preparación)
> Basado en: [BL-F0 v0.1](../../01-funcional/bl-f0/README.md) (relevamiento de Pablo del 18/12/2026) · [resumen de la reunión del 03/12/2026](../../00-contexto/2026-12-03_resumen-reunion-inicial.md) · [Base Operativa](../../gestion/plan-cm/2026-12-11_base-operativa-proyecto.md)
> Reemplaza a: [propuesta del 22/12/2026](../historico/2026-12-22_propuesta-atributos-calidad.md) (superseded)
> Participantes previstos: PO: Marcelo Moreno (propuesto), con aporte de Laura Schaller y Mariela Schafer · Arquitecto: **a definir** (IA-01)
> Última actualización: 2026-12-24

## Para qué sirve

Prepara la sesión con el PO y el arquitecto para que se dedique a decidir y no a descubrir. Hay un archivo por atributo candidato, cada uno con al menos un escenario, y una matriz que propone qué atributos dirigirían las decisiones de diseño.

Son 17 atributos y 24 escenarios: 18 rescatados de BL-F0 o de la reunión y 6 interpretados por nosotros. Todo es propuesta: la clasificación y el impacto los confirman el PO y el arquitecto, y las medidas quedan abiertas.

## Cómo leer cada archivo

- **Clasificación propuesta y confirmada.** La propuesta es nuestra y lleva su justificación. La confirmada queda vacía hasta la sesión, porque la prioridad la decide la persona (regla del skill).
- **Impacto en la arquitectura**, propuesto y a confirmar por el arquitecto.
- **Escenarios** con las seis partes del SEI y su **origen**: *Rescatado* cita la HU, la regla o la reunión de donde sale; *Interpretado* es una propuesta nuestra que no está en ninguna fuente. Cada uno trae la pregunta para el PO y para el arquitecto. Lo que ninguna fuente dice figura como **No definido**.
- **Datos que necesita**, del pedido de datos, y tensiones e ítems abiertos relacionados.
- Los IDs con **C** (RNF-C, ESC-B, RES-C, CP-C) son provisorios y estables. En `atributos-calidad.md` se asignan los definitivos.

## Criterios

**Clasificación** (equivale a la prioridad Alta, Media y Baja del skill):

| Clasificación | Prioridad del skill | Significado |
|---|---|---|
| Crítico | Alta | Si falla, el sistema no cumple su propósito |
| Importante | Media | El sistema sirve sin él, con una alternativa |
| Deseable | Baja | Suma, pero no es imprescindible |

**Impacto en la arquitectura** (criterio del árbol de utilidad de ATAM):

| Impacto | Significado |
|---|---|
| Alto | Obliga a decidir la estructura (estilo, despliegue, datos, distribución) y es caro de cambiar después |
| Medio | Se resuelve con patrones o componentes acotados, sin cambiar la estructura global |
| Bajo | Se resuelve en el diseño de detalle, la interfaz o la configuración |

**Candidato a driver:** *Sí* si es Crítico con impacto Alto. *A evaluar* si es Crítico con impacto Medio o Importante con impacto Alto: la sesión decide si sube o baja. *No* en el resto. Los drivers confirmados son los que toma el skill arquitectura-referencia en la fase 3b.

## Matriz

| ID | Atributo | Clasificación propuesta | Impacto propuesto | Driver | Escenarios | Confirmado |
|---|---|---|---|---|---|---|
| [RNF-C01](rnf-c01-rendimiento-escalabilidad-picos.md) | Rendimiento y escalabilidad en picos | Crítico | Alto | Sí | ESC-B01 (R), ESC-B02 (R) | — |
| [RNF-C02](rnf-c02-rendimiento-reportes.md) | Rendimiento de reportes | Importante | Alto | A evaluar | ESC-B03 (R), ESC-B10 (R) | — |
| [RNF-C03](rnf-c03-seguridad-informacion.md) | Seguridad de la información (security) | Crítico | Alto | Sí | ESC-B04 (R), ESC-B11 (R) | — |
| [RNF-C04](rnf-c04-privacidad-proteccion-datos.md) | Privacidad y protección de datos personales | Crítico | Medio | A evaluar | ESC-B05 (R), ESC-B12 (I) | — |
| [RNF-C05](rnf-c05-disponibilidad.md) | Disponibilidad | Importante | Alto | A evaluar | ESC-B06 (I), ESC-B13 (I) | — |
| [RNF-C06](rnf-c06-resiliencia-integraciones.md) | Resiliencia ante fallas de integraciones | Importante | Medio | No | ESC-B07 (R), ESC-B14 (R) | — |
| [RNF-C07](rnf-c07-compatibilidad-servicios-expuestos.md) | Compatibilidad de los servicios expuestos | Crítico | Medio | A evaluar | ESC-B08 (R) | — |
| [RNF-C08](rnf-c08-operacion-sin-conexion-app.md) | Operación sin conexión de la app del coordinador | Importante | Alto | A evaluar | ESC-B09 (R), ESC-B15 (I) | — |
| [RNF-C09](rnf-c09-auditabilidad.md) | Auditabilidad | Importante | Medio | No | ESC-B16 (R) | — |
| [RNF-C10](rnf-c10-usabilidad.md) | Usabilidad del backoffice | Importante | Bajo | No | ESC-B17 (R) | — |
| [RNF-C11](rnf-c11-accesibilidad.md) | Accesibilidad | Deseable | Bajo | No | ESC-B18 (I) | — |
| [RNF-C12](rnf-c12-mantenibilidad-reglas.md) | Mantenibilidad de las reglas de negocio | Importante | Alto | A evaluar | ESC-B19 (R) | — |
| [RNF-C13](rnf-c13-observabilidad.md) | Observabilidad | Importante | Medio | No | ESC-B20 (R) | — |
| [RNF-C14](rnf-c14-flexibilidad-multicliente-plataformas.md) | Flexibilidad: multi-cliente y plataformas | Deseable | Alto | No | ESC-B21 (R) | — |
| [RNF-C15](rnf-c15-capacidad-almacenamiento.md) | Capacidad de almacenamiento | Importante | Medio | No | ESC-B22 (R) | — |
| [RNF-C16](rnf-c16-procesos-masivos.md) | Procesos masivos | Importante | Medio | No | ESC-B23 (R) | — |
| [RNF-C17](rnf-c17-testabilidad.md) | Testabilidad | Importante | Alto | A evaluar | ESC-B24 (I) | — |

En la columna Escenarios, (R) es rescatado e (I) es interpretado.

## Lectura de la matriz

- **Drivers propuestos (2):** RNF-C01 Rendimiento y escalabilidad en picos, RNF-C03 Seguridad de la información (security). Son los que tienen más evidencia y los que condicionan la estructura.
- **A evaluar (7):** RNF-C02, RNF-C04, RNF-C05, RNF-C07, RNF-C08, RNF-C12, RNF-C17. Resolver estos es el trabajo principal de la sesión.
- **Casos discutibles.** RNF-C12 (reglas) y RNF-C17 (testabilidad) son críticos para el proyecto pero no para el usuario: con la definición del skill quedan Importantes. RNF-C02 (reportes) sube a Crítico si son los que tiran abajo el sistema en los picos (ESC-B10).
- **Deseable con impacto Alto.** RNF-C14 (multi-cliente) no es driver, pero agregarlo después es muy caro. La decisión de alcance (IA-06) tiene que tomarse antes de la arquitectura.
- **Demasiados críticos.** Se proponen cuatro (RNF-C01, C03, C04, C07) y el skill recomienda dos o tres de prioridad Alta (IA-08). RNF-C07 podría tratarse solo como restricción (RES-C05).

## Archivos

- [contexto-y-restricciones.md](contexto-y-restricciones.md): contexto de calidad, restricciones, tensiones, ítems abiertos y pedido de datos.
- Un archivo `rnf-cNN-*.md` por atributo (enlazados en la matriz).

## Próximos pasos

1. Definir el arquitecto (IA-01) y lanzar el pedido de datos.
2. Validar los escenarios con Laura y Mariela (los rescatados) y con el PO (los interpretados).
3. Sesión con PO y arquitecto: confirmar clasificación e impacto, completar medidas, restricciones y compromisos (fases 2 a 5 del skill).
4. Escribir `atributos-calidad.md` en `02-atributos-calidad/`. Se valida como BL-Q1 según el gate de la Base Operativa, después de la elicitación de la fase 1d.
