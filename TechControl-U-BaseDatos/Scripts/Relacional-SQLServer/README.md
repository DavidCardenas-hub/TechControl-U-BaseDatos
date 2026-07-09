# Base de Datos Relacional - SQL Server

Esta carpeta contiene los scripts utilizados para la implementación de la base de datos relacional del sistema **UniTrack**, desarrollado por el startup **TechControl U**.

La base de datos relacional fue implementada en **Microsoft SQL Server** y permite organizar la información del sistema mediante tablas, claves primarias, claves foráneas, restricciones, índices, funciones y procedimientos almacenados.

---

## Base de datos

Nombre de la base de datos:

```sql
unitrack_sql
```

---

## Archivos

### `01_creacion_base_datos_relacional.sql`

Contiene el script de creación de la base de datos y sus tablas principales.

Incluye:

- Creación de la base de datos `unitrack_sql`.
- Creación de tablas.
- Definición de claves primarias.
- Definición de claves foráneas.
- Restricciones `UNIQUE`.
- Restricciones `CHECK`.
- Valores `DEFAULT`.

Tablas principales:

- `Rol`
- `Usuario`
- `Tipo_Equipo`
- `Estado_Equipo`
- `Ubicacion`
- `Equipo`
- `Software`
- `Equipo_Software`
- `Accesorio`
- `Prestamo`
- `Reserva`
- `Reporte_Falla`
- `Tecnico`
- `Mantenimiento`
- `Historial_Equipo`

---

### `02_insercion_datos_relacional.sql`

Contiene los datos de prueba insertados en las tablas de la base de datos relacional.

Incluye registros para:

- Roles.
- Tipos de equipo.
- Estados de equipo.
- Ubicaciones.
- Software.
- Técnicos.
- Usuarios.
- Equipos.
- Accesorios.
- Relación equipo-software.
- Préstamos.
- Reservas.
- Reportes de falla.
- Mantenimientos.
- Historial de equipos.

---

### `03_indices_relacional.sql`

Contiene los índices creados para optimizar las consultas más frecuentes del sistema.

Los índices se aplican sobre campos relacionados con:

- Estado y ubicación de equipos.
- Estado y fechas de préstamos.
- Fechas de reservas.
- Prioridad y estado de reportes de falla.
- Fecha de mantenimientos.
- Historial de eventos por equipo.

---

### `04_consultas_relacional.sql`

Contiene las consultas implementadas para validar el funcionamiento de la base de datos relacional.

Incluye:

- Consultas con `SELECT`.
- Consultas con `JOIN`.
- Consultas con `GROUP BY`.
- Procedimientos almacenados.
- Funciones.
- Consultas usando índices.

Consultas principales:

- Listar equipos disponibles.
- Contar equipos por estado.
- Buscar equipos por estado.
- Listar préstamos activos o retrasados.
- Calcular días de retraso.
- Consultar préstamos por usuario.
- Consultar reservas por rango de fechas.
- Detectar cruces de reservas.
- Calcular duración de reservas.
- Consultar reportes de falla pendientes o en revisión.
- Contar reportes por prioridad y estado.
- Consultar reportes por prioridad.
- Listar mantenimientos.
- Contar mantenimientos por equipo.
- Consultar historial de eventos de un equipo.

---

## Orden de ejecución

Ejecutar los archivos en el siguiente orden:

1. `01_creacion_base_datos_relacional.sql`
2. `02_insercion_datos_relacional.sql`
3. `03_indices_relacional.sql`
4. `04_consultas_relacional.sql`

---

## Herramienta recomendada

Se recomienda ejecutar estos scripts en:

- Microsoft SQL Server
- SQL Server Management Studio