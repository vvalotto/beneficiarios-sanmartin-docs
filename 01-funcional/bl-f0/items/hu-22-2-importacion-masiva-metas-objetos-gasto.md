---
id: HU-22.2
titulo: "Importación masiva de metas, objetos del gasto, finalidad/función y oficinas desde Major"
plataforma: Web
baseline: BL-F0
estado_documental: borrador
validacion: pendiente
origen: "Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)"
orden_en_origen: 14
---

# HU-22.2 | Importación masiva de metas, objetos del gasto, finalidad/función y oficinas desde Major

## Actor y objetivo

Como Administrador o Asistente administrador, quiero importar clasificadores presupuestarios y oficinas mediante servicios web del sistema Major, para mantenerlos actualizados.

## Reglas de negocio

- **RN050** — Concurrencia bloqueada: Solo una importación a la vez; el usuario no debe cerrar la ventana ni iniciar otra importación mientras corre el proceso.

## Excepciones y casos raros

_(sin completar en el original)_

## AS-IS: mantener / cambiar / eliminar

_(sin completar en el original)_

## Problemas o requisitos de calidad

Integración vía servicios web: Consume 4 endpoints específicos del sistema Major (Finalidad/función, EstructuraProgramatica, Objetos de gasto y Oficinas).

## Preguntas abiertas

¿Es la mejor solución trabajar con la estructura presupuestaria o se podría cambiar para trabajar con el plan de cuentas?
