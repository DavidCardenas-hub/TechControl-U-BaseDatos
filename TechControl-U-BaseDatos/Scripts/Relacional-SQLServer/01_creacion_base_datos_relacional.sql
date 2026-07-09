--========================================================
-- Creacion de la Base de Datos relacional unitrack_sql
--========================================================
CREATE DATABASE unitrack_sql;
GO

USE unitrack_sql;
GO
--=========================================================
-- Creacion de la tabal Rol
--=========================================================
CREATE TABLE Rol
(
    id_rol INT IDENTITY(1,1) NOT NULL,
    nombre_rol VARCHAR(40) NOT NULL,

    CONSTRAINT PK_Rol PRIMARY KEY (id_rol),
    CONSTRAINT UQ_Rol_nombre_rol UNIQUE (nombre_rol),
    CONSTRAINT CHK_Rol_nombre_rol CHECK (nombre_rol IN ('estudiante', 'docente', 'administrativo', 'tecnico'))
);
GO
--=========================================================
-- Creacion de la tabal Tipo_Equipo
--=========================================================
CREATE TABLE Tipo_Equipo
(
    id_tipo_equipo INT IDENTITY(1,1) NOT NULL,
    nombre_tipo VARCHAR(50) NOT NULL,
    descripcion_tipo VARCHAR(150),

    CONSTRAINT PK_Tipo_Equipo PRIMARY KEY (id_tipo_equipo),
    CONSTRAINT UQ_Tipo_Equipo_nombre_tipo UNIQUE (nombre_tipo)
);
GO
--=========================================================
-- Creacion de la tabal Estado_Equipo
--=========================================================
CREATE TABLE Estado_Equipo
(
    id_estado_equipo INT IDENTITY(1,1) NOT NULL,
    nombre_estado VARCHAR(30) NOT NULL,

    CONSTRAINT PK_Estado_Equipo PRIMARY KEY (id_estado_equipo),
    CONSTRAINT UQ_Estado_Equipo_nombre_estado UNIQUE (nombre_estado),
    CONSTRAINT CHK_Estado_Equipo_nombre_estado CHECK (
        nombre_estado IN ('disponible', 'prestado', 'reservado', 'en mantenimiento', 'fuera de servicio')
    )
);
GO
--=========================================================
-- Creacion de la tabal Ubicacion
--=========================================================
CREATE TABLE Ubicacion
(
    id_ubicacion INT IDENTITY(1,1) NOT NULL,
    nombre_ubicacion VARCHAR(80) NOT NULL,
    tipo_ubicacion VARCHAR(40) NOT NULL,
    descripcion_ubicacion VARCHAR(150),

    CONSTRAINT PK_Ubicacion PRIMARY KEY (id_ubicacion),
    CONSTRAINT CHK_Ubicacion_tipo_ubicacion CHECK (
        tipo_ubicacion IN ('biblioteca', 'aula', 'laboratorio', 'cubiculo', 'almacen')
    )
);
GO
--=========================================================
-- Creacion de la tabal Software
--=========================================================
CREATE TABLE Software
(
    id_software INT IDENTITY(1,1) NOT NULL,
    nombre_software VARCHAR(80) NOT NULL,
    version_software VARCHAR(30),
    descripcion_software VARCHAR(150),

    CONSTRAINT PK_Software PRIMARY KEY (id_software)
);
GO
--=========================================================
-- Creacion de la tabal Tecnico
--=========================================================
CREATE TABLE Tecnico
(
    id_tecnico INT IDENTITY(1,1) NOT NULL,
    nombre_tecnico VARCHAR(50) NOT NULL,
    apellido_tecnico VARCHAR(50) NOT NULL,
    correo_tecnico VARCHAR(100) NOT NULL,
    especialidad VARCHAR(80),

    CONSTRAINT PK_Tecnico PRIMARY KEY (id_tecnico),
    CONSTRAINT UQ_Tecnico_correo_tecnico UNIQUE (correo_tecnico)
);
GO
--=========================================================
-- Creacion de la tabal Usuario
--=========================================================
CREATE TABLE Usuario
(
    id_usuario INT IDENTITY(1,1) NOT NULL,
    id_rol INT NOT NULL,
    nombre_usuario VARCHAR(50) NOT NULL,
    apellido_usuario VARCHAR(50) NOT NULL,
    codigo_usuario VARCHAR(10) NOT NULL,
    correo_usuario VARCHAR(100) NOT NULL,
    telefono_usuario VARCHAR(15),

    CONSTRAINT PK_Usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_Usuario_codigo_usuario UNIQUE (codigo_usuario),
    CONSTRAINT UQ_Usuario_correo_usuario UNIQUE (correo_usuario),

    CONSTRAINT FK_Rol_TO_Usuario FOREIGN KEY (id_rol)
        REFERENCES Rol(id_rol)
);
GO
--=========================================================
-- Creacion de la tabal Equipo
--=========================================================
CREATE TABLE Equipo
(
    id_equipo INT IDENTITY(1,1) NOT NULL,
    id_tipo_equipo INT NOT NULL,
    id_estado_equipo INT NOT NULL,
    id_ubicacion INT NOT NULL,
    codigo_patrimonial VARCHAR(30) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    numero_serie VARCHAR(50),

    CONSTRAINT PK_Equipo PRIMARY KEY (id_equipo),
    CONSTRAINT UQ_Equipo_codigo_patrimonial UNIQUE (codigo_patrimonial),
    CONSTRAINT UQ_Equipo_numero_serie UNIQUE (numero_serie),

    CONSTRAINT FK_Tipo_Equipo_TO_Equipo FOREIGN KEY (id_tipo_equipo)
        REFERENCES Tipo_Equipo(id_tipo_equipo),

    CONSTRAINT FK_Estado_Equipo_TO_Equipo FOREIGN KEY (id_estado_equipo)
        REFERENCES Estado_Equipo(id_estado_equipo),

    CONSTRAINT FK_Ubicacion_TO_Equipo FOREIGN KEY (id_ubicacion)
        REFERENCES Ubicacion(id_ubicacion)
);
GO
--=========================================================
-- Creacion de la tabal Equipo_Software
--=========================================================
CREATE TABLE Equipo_Software
(
    id_equipo INT NOT NULL,
    id_software INT NOT NULL,
    fecha_instalacion DATETIME,

    CONSTRAINT PK_Equipo_Software PRIMARY KEY (id_equipo, id_software),

    CONSTRAINT FK_Equipo_TO_Equipo_Software FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo),

    CONSTRAINT FK_Software_TO_Equipo_Software FOREIGN KEY (id_software)
        REFERENCES Software(id_software)
);
GO
--=========================================================
-- Creacion de la tabal Accesorio
--=========================================================
CREATE TABLE Accesorio
(
    id_accesorio INT IDENTITY(1,1) NOT NULL,
    id_equipo INT NOT NULL,
    nombre_accesorio VARCHAR(80) NOT NULL,
    estado_accesorio VARCHAR(30) NOT NULL,

    CONSTRAINT PK_Accesorio PRIMARY KEY (id_accesorio),

    CONSTRAINT CHK_Accesorio_estado_accesorio CHECK (
        estado_accesorio IN ('operativo', 'dañado', 'perdido', 'en revision')
    ),

    CONSTRAINT FK_Equipo_TO_Accesorio FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo)
);
GO
--=========================================================
-- Creacion de la tabal Prestamo
--=========================================================
CREATE TABLE Prestamo
(
    id_prestamo INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    id_equipo INT NOT NULL,
    fecha_hora_prestamo DATETIME NOT NULL DEFAULT GETDATE(),
    fecha_hora_devolucion_estimada DATETIME,
    fecha_hora_devolucion_real DATETIME,
    estado_prestamo VARCHAR(30) NOT NULL DEFAULT 'activo',
    estado_devolucion VARCHAR(30),
    observaciones VARCHAR(300),

    CONSTRAINT PK_Prestamo PRIMARY KEY (id_prestamo),

    CONSTRAINT CHK_Prestamo_estado_prestamo CHECK (
        estado_prestamo IN ('activo', 'devuelto', 'retrasado', 'cancelado')
    ),

    CONSTRAINT CHK_Prestamo_estado_devolucion CHECK (
        estado_devolucion IS NULL OR estado_devolucion IN ('pendiente', 'devuelto', 'devuelto con observacion')
    ),

    CONSTRAINT FK_Usuario_TO_Prestamo FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario),

    CONSTRAINT FK_Equipo_TO_Prestamo FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo)
);
GO
--=========================================================
-- Creacion de la tabal Reserva
--=========================================================
CREATE TABLE Reserva
(
    id_reserva INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    id_equipo INT NOT NULL,
    fecha_hora_inicio DATETIME NOT NULL,
    fecha_hora_fin DATETIME NOT NULL,
    estado_reserva VARCHAR(30) NOT NULL DEFAULT 'activa',
    motivo_reserva VARCHAR(200),

    CONSTRAINT PK_Reserva PRIMARY KEY (id_reserva),

    CONSTRAINT CHK_Reserva_estado_reserva CHECK (
        estado_reserva IN ('activa', 'cancelada', 'finalizada', 'vencida')
    ),

    CONSTRAINT CHK_Reserva_fechas CHECK (
        fecha_hora_fin > fecha_hora_inicio
    ),

    CONSTRAINT FK_Usuario_TO_Reserva FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario),

    CONSTRAINT FK_Equipo_TO_Reserva FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo)
);
GO
--=========================================================
-- Creacion de la tabal Reporte_Falla
--=========================================================
CREATE TABLE Reporte_Falla
(
    id_reporte INT IDENTITY(1,1) NOT NULL,
    id_equipo INT NOT NULL,
    id_usuario INT NOT NULL,
    descripcion_falla VARCHAR(300) NOT NULL,
    fecha_hora_reporte DATETIME NOT NULL DEFAULT GETDATE(),
    estado_reporte VARCHAR(30) NOT NULL DEFAULT 'pendiente',
    prioridad VARCHAR(20) NOT NULL DEFAULT 'media',
    observaciones VARCHAR(300),

    CONSTRAINT PK_Reporte_Falla PRIMARY KEY (id_reporte),

    CONSTRAINT CHK_Reporte_Falla_estado_reporte CHECK (
        estado_reporte IN ('pendiente', 'en revision', 'atendido', 'cerrado')
    ),

    CONSTRAINT CHK_Reporte_Falla_prioridad CHECK (
        prioridad IN ('baja', 'media', 'alta')
    ),

    CONSTRAINT FK_Equipo_TO_Reporte_Falla FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo),

    CONSTRAINT FK_Usuario_TO_Reporte_Falla FOREIGN KEY (id_usuario)
        REFERENCES Usuario(id_usuario)
);
GO
--=========================================================
-- Creacion de la tabal Mantenimiento
--=========================================================
CREATE TABLE Mantenimiento
(
    id_mantenimiento INT IDENTITY(1,1) NOT NULL,
    id_equipo INT NOT NULL,
    id_tecnico INT NOT NULL,
    id_reporte INT NULL,
    fecha_hora_mantenimiento DATETIME NOT NULL DEFAULT GETDATE(),
    tipo_mantenimiento VARCHAR(30) NOT NULL,
    descripcion_mantenimiento VARCHAR(300) NOT NULL,
    resultado_mantenimiento VARCHAR(200),
    estado_mantenimiento VARCHAR(30) NOT NULL DEFAULT 'programado',

    CONSTRAINT PK_Mantenimiento PRIMARY KEY (id_mantenimiento),

    CONSTRAINT CHK_Mantenimiento_tipo_mantenimiento CHECK (
        tipo_mantenimiento IN ('preventivo', 'correctivo')
    ),

    CONSTRAINT CHK_Mantenimiento_estado_mantenimiento CHECK (
        estado_mantenimiento IN ('programado', 'en proceso', 'finalizado', 'cancelado')
    ),

    CONSTRAINT FK_Equipo_TO_Mantenimiento FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo),

    CONSTRAINT FK_Tecnico_TO_Mantenimiento FOREIGN KEY (id_tecnico)
        REFERENCES Tecnico(id_tecnico),

    CONSTRAINT FK_Reporte_Falla_TO_Mantenimiento FOREIGN KEY (id_reporte)
        REFERENCES Reporte_Falla(id_reporte)
);
GO
--=========================================================
-- Creacion de la tabal Historial_Equipo
--=========================================================
CREATE TABLE Historial_Equipo
(
    id_historial INT IDENTITY(1,1) NOT NULL,
    id_equipo INT NOT NULL,
    tipo_evento VARCHAR(40) NOT NULL,
    descripcion_evento VARCHAR(300) NOT NULL,
    fecha_hora_evento DATETIME NOT NULL DEFAULT GETDATE(),
    estado_anterior VARCHAR(30),
    estado_nuevo VARCHAR(30),

    CONSTRAINT PK_Historial_Equipo PRIMARY KEY (id_historial),

    CONSTRAINT CHK_Historial_Equipo_tipo_evento CHECK (
        tipo_evento IN ('prestamo', 'reserva', 'reporte falla', 'mantenimiento', 'cambio estado')
    ),

    CONSTRAINT FK_Equipo_TO_Historial_Equipo FOREIGN KEY (id_equipo)
        REFERENCES Equipo(id_equipo)
);
GO
