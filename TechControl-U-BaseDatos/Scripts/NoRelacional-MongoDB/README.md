# Base de Datos No Relacional - MongoDB

Esta carpeta contiene los scripts utilizados para la implementación de la base de datos no relacional del sistema **UniTrack**, desarrollado por el startup **TechControl U**.

La base de datos no relacional fue implementada en **MongoDB** usando un enfoque orientado a documentos. Este enfoque permite representar información flexible mediante colecciones, documentos embebidos, arreglos y referencias mediante `ObjectId`.

---

## Base de datos

Nombre de la base de datos:

```js
unitrack_nosql
```

---

## Archivos

### `01_creacion_colecciones_nosql.js`

Contiene el script de creación de las colecciones de MongoDB.

Incluye:

- Creación de la base de datos `unitrack_nosql`.
- Creación de colecciones.
- Validaciones de esquema mediante `$jsonSchema`.
- Definición de campos obligatorios.
- Definición de tipos de datos mediante `bsonType`.
- Definición de valores permitidos mediante `enum`.

Colecciones principales:

- `usuarios`
- `equipos`
- `prestamos`
- `reservas`
- `reportes_falla`
- `mantenimientos`
- `historial_equipos`

---

### `02_insercion_datos_nosql.js`

Contiene los documentos de prueba insertados en las colecciones de MongoDB.

Incluye:

- Inserción de usuarios.
- Inserción de equipos.
- Inserción de préstamos.
- Inserción de reservas.
- Inserción de reportes de falla.
- Inserción de mantenimientos.
- Inserción de historial de equipos.

También utiliza:

- `ObjectId` para identificar documentos.
- Documentos embebidos.
- Arreglos.
- Referencias entre colecciones.
- Función `fechaLima` para crear fechas con hora de Perú.

---

### `03_consultas_nosql.js`

Contiene las consultas implementadas para validar el funcionamiento de la base de datos no relacional.

Incluye consultas con:

- `find`
- Proyecciones
- Ordenamientos
- `aggregate`
- `$group`
- `$sort`
- `$lookup`
- `$project`
- `$unwind`

Consultas principales:

- Obtener equipos disponibles.
- Contar equipos por estado actual.
- Listar préstamos con datos de usuario y equipo.
- Obtener préstamos activos o retrasados.
- Consultar reservas activas.
- Obtener reportes de falla pendientes o en revisión.
- Contar reportes de falla por prioridad.
- Listar mantenimientos con técnico, equipo y reporte asociado.
- Consultar historial de eventos de los equipos.
- Obtener cantidad de eventos por tipo en el historial.

---

## Orden de ejecución

Ejecutar los archivos en el siguiente orden:

1. `01_creacion_colecciones_nosql.js`
2. `02_insercion_datos_nosql.js`
3. `03_consultas_nosql.js`

---

## Herramienta recomendada

Se recomienda ejecutar estos scripts en:

- MongoDB Compass
- MongoDB Shell

---

## Características del modelo documental

El modelo no relacional de UniTrack utiliza:

- Documentos embebidos para datos consultados frecuentemente en conjunto.
- Arreglos para software instalado, accesorios e historial reciente.
- Referencias mediante `ObjectId` para relacionar documentos.
- Validación de esquema para mantener consistencia.
- Agregaciones para obtener información relacionada entre colecciones.

---

## Nota

MongoDB no utiliza claves foráneas como una base de datos relacional. Sin embargo, en este proyecto se representan relaciones mediante referencias con `ObjectId` y consultas con `$lookup`.