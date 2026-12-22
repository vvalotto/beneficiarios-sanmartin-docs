# Servicios que el sistema expone a otros

> Baseline: BL-F0 (relevamiento AS-IS) · Estado documental: borrador · Validación: pendiente
> Origen: Resumen_Historias_Usuario.docx (Pablo Villanueva, mail del 18/12/2026)

Contratos que el sistema nuevo no puede romper. Alimentan el inventario de ítems del legado (CI-L) y los tests de contrato (Base Operativa, §7).

- **estadoBeneficios**: dado un CUIT devuelve los beneficios
- **GetBeneficiosCapacitacion**: recibe el id de un beneficio y retorna la lista de beneficiarios

## Pendiente de relevar

- Consumidores de cada servicio.
- Formato y especificación del contrato (WSDL, OpenAPI u otro) y si está versionada.
