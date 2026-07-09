# TechControl U 🚀

Startup académico que desarrolla **UniTrack**, un Sistema de Gestión de Equipos Tecnológicos Universitarios.

Proyecto desarrollado para el curso **Diseño de Base de Datos** de la Universidad Peruana de Ciencias Aplicadas.

---

## 💻 Producto

**UniTrack - Sistema de Gestión de Equipos Tecnológicos Universitarios**

UniTrack es un sistema orientado a la gestión, control y trazabilidad de equipos tecnológicos universitarios. La solución permite administrar información relacionada con equipos, usuarios, préstamos, reservas, reportes de fallas, mantenimientos, software instalado, accesorios e historial de uso.

El proyecto considera dos enfoques de base de datos:

- **Base de datos relacional**, implementada en Microsoft SQL Server.
- **Base de datos no relacional**, implementada en MongoDB.

---

## 🎯 Objetivo del proyecto

Diseñar e implementar una solución de base de datos que permita organizar la información de equipos tecnológicos universitarios, facilitando el control de disponibilidad, préstamos, reservas, incidencias técnicas, mantenimientos e historial de uso.

---

## 👥 Integrantes

- Ángel Cárdenas Cabrera - u20241g131
- Sebastián Mayta Hau - u202216162
- Sunio Landa Sánchez - u202423973
- Matías Palacios Paulino - u202320909
- Bruno Contreras Valenzuela - u20251o832

---

## 🧰 Herramientas utilizadas

- Visual Paradigm Online
- Visual Studio Code
- ERD Editor
- Microsoft SQL Server
- SQL Server Management Studio
- MongoDB
- MongoDB Compass
- Git
- GitHub

---

## 🏗️ Estructura del repositorio

```text
TechControl-U-BaseDatos
│
├── Diagramas
│   ├── Evidencias-Implementacion-Modelo-Fisico
│   ├── ModeloConceptual.jpeg
│   ├── ModeloFisico.erd.json
│   ├── ModeloFisico.png
│   ├── ModeloLogico.erd.json
│   └── ModeloLogico.png
│
├── Entrevistas
│   ├── Evidencias
│   ├── Resumenes
│   └── enlaces_entrevistas.md
│
├── Informe
│   ├── Hito1-TP1
│   └── Hito2-TF1
│
├── Presentacion
│   ├── Hito1-TP1
│   └── Hito2-TF1
│
├── Scripts
│   ├── Relacional-SQLServer
│   │   ├── 01_creacion_base_datos_relacional.sql
│   │   ├── 02_insercion_datos_relacional.sql
│   │   ├── 03_indices_relacional.sql
│   │   ├── 04_consultas_relacional.sql
│   │   └── README.md
│   │
│   ├── NoRelacional-MongoDB
│   │   ├── 01_creacion_colecciones_nosql.js
│   │   ├── 02_insercion_datos_nosql.js
│   │   ├── 03_consultas_nosql.js
│   │   └── README.md
│   │
│   └── README.md
│
└── README.md
```
## 📂 Contenido del repositorio

El repositorio está estructurado con los principales artefactos desarrollados a lo largo del ciclo de vida del proyecto:

* **Documentación General:**
    * 📄 Informe del proyecto en formato `DOCX` y `PDF`.
    * 📊 Presentación del proyecto en formato `PPTX` y `PDF`.
    * 📋 Evidencias, enlaces y resúmenes de las entrevistas realizadas.
* **Modelado de Datos:**
    * 📐 Modelo conceptual utilizando la notación Chen.
    * 🗺️ Modelo lógico relacional en formato `.erd.json`.
    * 🏗️ Modelo físico relacional en formato `.erd.json`.
    * 🖼️ Diagramas exportados en formato `PNG` y evidencias de tablas generadas en ERD Editor.
* **Scripts de Base de Datos:**
    * 💻 Scripts de creación, inserción y optimización relacional para **SQL Server**.
    * 🍃 Scripts de colecciones, validaciones de esquema e inserción documental para **MongoDB**.

## 🗄️ Base de datos relacional

La base de datos relacional fue diseñada e implementada en Microsoft SQL Server.

El modelo relacional utiliza tablas normalizadas, claves primarias, claves foráneas, restricciones de integridad, restricciones CHECK, valores DEFAULT, índices, procedimientos almacenados y funciones.

### 📋 Principales Tablas
* `Rol` | `Usuario` | `Tipo_Equipo` | `Estado_Equipo` | `Ubicacion`
* `Equipo` | `Software` | `Equipo_Software` | `Accesorio` | `Prestamo`
* `Reserva` | `Reporte_Falla` | `Tecnico` | `Mantenimiento` | `Historial_Equipo`

### 💻 Scripts Relacionales
* **Ubicación:** `Scripts/Relacional-SQLServer`
* **Archivos incluidos:**
    * 📄 `01_creacion_base_datos_relacional.sql`: Creación de la base de datos y estructura de tablas.
    * 📄 `02_insercion_datos_relacional.sql`: Inserción de registros y datos de prueba.
    * 📄 `03_indices_relacional.sql`: Creación de índices para optimización y velocidad de consultas.
    * 📄 `04_consultas_relacional.sql`: Catálogo de consultas, funciones y procedimientos almacenados.

## 🍃 Base de datos no relacional

La base de datos no relacional fue diseñada e implementada en MongoDB usando un enfoque orientado a documentos.

El modelo documental permite representar información flexible mediante colecciones, documentos embebidos, arreglos y referencias mediante ObjectId.

### 📋 Principales Colecciones
* `usuarios` | `equipos` | `prestamos` | `reservas` | `reportes_falla` | `mantenimientos` | `historial_equipos`

### ✨ Características del Modelo Documental
* 🔹 **Documentos embebidos** para optimizar la cohesión de los datos.
* 🔹 **Arreglos internos** para la gestión de software instalado, accesorios e historial reciente.
* 🔹 **Referencias dirigidas** mediante `ObjectId`.
* 🔹 **Validación estricta de esquema** implementada mediante *JSON Schema*.
* 🔹 **Consultas avanzadas** con filtros, proyecciones, ordenamientos y etapas de agregación.
* 🔹 Relación cruzada entre colecciones mediante la etapa `$lookup`.

### 💻 Scripts No Relacionales
* **Ubicación:** `Scripts/NoRelacional-MongoDB`
* **Archivos incluidos:**
    * 📄 `01_creacion_colecciones_nosql.js`: Creación de las colecciones y configuración de validaciones de esquema.
    * 📄 `02_insercion_datos_nosql.js`: Registro de documentos de prueba.
    * 📄 `03_consultas_nosql.js`: Consultas usando `find`, `aggregate`, `$group`, `$sort` y `$lookup`.

## 📦 Entregables del Proyecto

### 📐 TP1 - Diseño Preliminar de Base de Datos
Durante la primera fase del proyecto se desarrollaron los siguientes componentes:
- [x] **Startup Profile** y definición del entorno.
- [x] Identificación de la **problemática** mediante la metodología 5W y 2H.
- [x] Definición de **segmentos objetivo**.
- [x] Diseño, ejecución y análisis exhaustivo de **entrevistas**.
- [x] Matriz de **requisitos funcionales y no funcionales**.
- [x] **Modelo conceptual** detallado en notación Chen.
- [x] Planteamiento del **enfoque relacional** inicial.
- [x] **Modelo lógico relacional** y **modelo físico preliminar**.

### 🏆 TF1 - Implementación de Base de Datos Relacional y No Relacional
En la entrega final se consolidó e implementó la solución completa:
- [x] Actualización integral del informe del proyecto.
- [x] Definición del **enfoque no relacional** y diseño de colecciones con sus patrones documentales.
- [x] Implementación de **JSON Schema Validation** para MongoDB.
- [x] Evaluación arquitectónica y justificación técnica de la elección de MongoDB.
- [x] Actualización final del **modelo físico relacional** y estructuración del **diagrama de documentos**.
- [x] Scripts completos de creación, inserción y optimización (índices, funciones y procedimientos) en **SQL Server**.
- [x] Scripts completos de creación, validación, siembra de datos y agregaciones complejas en **MongoDB**.
- [x] Redacción de conclusiones, recomendaciones finales y producción del video explicativo *About-The-Team*.

## Instrucciones de ejecución

### 🛠️ Microsoft SQL Server
1. Abra **SQL Server Management Studio (SSMS)** y conéctese a su instancia.
2. Abra y ejecute el script de estructura inicial:
   ```sql
   Scripts/Relacional-SQLServer/01_creacion_base_datos_relacional.sql
   ```
3. Ejecute el script para poblar la base de datos con registros de prueba:
   ```sql
   Scripts/Relacional-SQLServer/02_insercion_datos_relacional.sql
   ```
4. Aplique las optimizaciones de rendimiento ejecutando:
   ```sql
   Scripts/Relacional-SQLServer/03_indices_relacional.sql
   ```
5. Pruebe y analice la lógica programada ejecutando el script de consultas:
   ```sql
   Scripts/Relacional-SQLServer/04_consultas_relacional.sql
   ```

## 🍃 MongoDB

1. Inicie **MongoDB Compass*** o conéctese a través de **MongoDB Shell (mongosh)**.

2. Ejecute el script de inicialización y validación estructural:l
   ```JavaScript
   Scripts/NoRelacional-MongoDB/01_creacion_colecciones_nosql.js
   ```
3. Ejecutar el script de inserción de documentos:
   ```JavaScript
   Scripts/NoRelacional-MongoDB/02_insercion_datos_nosql.js
   ```
4. Ejecutar el script de consultas:
   ```Javascript
   Scripts/NoRelacional-MongoDB/03_consultas_nosql.js
   ```

## ⚙️ Funcionalidades Representadas

El modelado y diseño arquitectónico de datos da soporte completo a los siguientes procesos de negocio de UniTrack:

* **Identificación**: Registro integral de usuarios y asignación de roles del sistema.
* **Inventario**: Registro y clasificación estricta de equipos tecnológicos por tipo, estado y ubicación.
* **Componentes**: Control de software instalado y catálogo de accesorios asociados a cada equipo.
* **Operaciones**: Flujo completo y control estricto para la gestión de préstamos y reservas.
* **Mantenimiento**: Registro detallado de reportes de fallas y asignación de mantenimientos correctivos/preventivos por técnicos.
* **Trazabilidad**: Generación de un historial de eventos por equipo y consultas de disponibilidad en tiempo real.

## 🔍 Consultas implementadas

### 📊 Consultas Relacionales (SQL Server)

* Listar equipos disponibles.
* Contar equipos por estado.
* Buscar equipos por estado mediante procedimiento almacenado.
* Listar préstamos activos o retrasados.
* Calcular días de retraso mediante función.
* Consultar préstamos por usuario.
* Consultar reservas por rango de fechas.
* Detectar cruces de reservas.
* Calcular duración de reservas.
* Consultar reportes de falla pendientes o en revisión.
* Contar reportes por prioridad y estado.
* Consultar reportes por prioridad.
* Listar mantenimientos con técnico, equipo y reporte asociado.
* Contar mantenimientos por equipo.
* Consultar historial de eventos por equipo.

### 🍃 Consultas No Relacionales (MongoDB)

* Obtener equipos disponibles.
* Contar equipos por estado actual.
* Listar préstamos con datos de usuario y equipo.
* Obtener préstamos activos o retrasados.
* Consultar reservas activas.
* Obtener reportes de falla pendientes o en revisión.
* Contar reportes de falla por prioridad.
* Listar mantenimientos con técnico, equipo y reporte asociado.
* Consultar historial de eventos de los equipos.
* Obtener cantidad de eventos por tipo en el historial.

## 🔗 Repositorio

Este repositorio evidencia el desarrollo del proyecto TechControl U - UniTrack para el curso de Diseño de Base de Datos, incluyendo los artefactos de análisis, diseño, implementación y validación de la solución.