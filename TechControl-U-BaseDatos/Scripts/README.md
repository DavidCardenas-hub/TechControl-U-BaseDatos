# Scripts de Base de Datos - UniTrack

Esta carpeta contiene los scripts utilizados para la implementación de las bases de datos del proyecto **UniTrack**, desarrollado por el startup **TechControl U**.

El proyecto incluye dos enfoques de base de datos:

- Base de datos relacional implementada en **Microsoft SQL Server**.
- Base de datos no relacional implementada en **MongoDB**.

---

## Relacional - SQL Server

La carpeta `Relacional-SQLServer` contiene los scripts para la base de datos relacional.

Archivos:

- `01_creacion_base_datos_relacional.sql`: creación de la base de datos y tablas.
- `02_insercion_datos_relacional.sql`: carga inicial de datos.
- `03_indices_relacional.sql`: creación de índices para optimizar consultas.
- `04_consultas_relacional.sql`: consultas, funciones y procedimientos almacenados.
- `README.md`: explicación específica de los scripts relacionales.

---

## No Relacional - MongoDB

La carpeta `NoRelacional-MongoDB` contiene los scripts para la base de datos no relacional.

Archivos:

- `01_creacion_colecciones_nosql.js`: creación de colecciones y validaciones de esquema.
- `02_insercion_datos_nosql.js`: inserción de documentos.
- `03_consultas_nosql.js`: consultas con filtros, agregaciones y relaciones mediante `$lookup`.
- `README.md`: explicación específica de los scripts no relacionales.

---

## Orden recomendado de ejecución

### SQL Server

1. `01_creacion_base_datos_relacional.sql`
2. `02_insercion_datos_relacional.sql`
3. `03_indices_relacional.sql`
4. `04_consultas_relacional.sql`

### MongoDB

1. `01_creacion_colecciones_nosql.js`
2. `02_insercion_datos_nosql.js`
3. `03_consultas_nosql.js`

---

## Nota

Los archivos `README.md` son documentos explicativos y no deben ejecutarse como scripts.