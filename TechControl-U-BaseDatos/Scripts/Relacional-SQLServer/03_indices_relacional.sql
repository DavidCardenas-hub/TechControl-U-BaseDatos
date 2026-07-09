--===========================================================================
--Indices auxiliares para la base de datos Relacional
--===========================================================================
USE unitrack_sql;
GO
--===========================================================================
-- Índices auxiliar para optimizar consulta 1, 2 y 3
--===========================================================================
CREATE INDEX IX_Equipo_Estado_Ubicacion
ON Equipo(id_estado_equipo, id_ubicacion);
GO
--===========================================================================
-- Índices auxiliares para optimizar consulta 4,5 y 6
--===========================================================================
CREATE INDEX IX_Prestamo_Estado_Fecha
ON Prestamo(estado_prestamo, fecha_hora_devolucion_estimada);
GO

CREATE INDEX IX_Prestamo_Usuario_Fecha
ON Prestamo(id_usuario, fecha_hora_prestamo DESC)
INCLUDE (
    id_equipo,
    fecha_hora_devolucion_estimada,
    fecha_hora_devolucion_real,
    estado_prestamo,
    estado_devolucion,
    observaciones
);
GO
--===========================================================================
-- Índices auxiliares para optimizar consulta 7 y 8
--===========================================================================
CREATE INDEX IX_Reserva_Fechas
ON Reserva(fecha_hora_inicio, fecha_hora_fin)
INCLUDE (id_usuario, id_equipo, estado_reserva, motivo_reserva);
GO

CREATE INDEX IX_Reserva_Equipo_Estado_Fechas
ON Reserva(id_equipo, estado_reserva, fecha_hora_inicio, fecha_hora_fin)
INCLUDE (id_usuario);
GO
--===========================================================================
-- Índices auxiliares para optimizar consulta 10,11 y 12
--===========================================================================
CREATE INDEX IX_Reporte_Estado_Prioridad_Fecha
ON Reporte_Falla(estado_reporte, prioridad, fecha_hora_reporte)
INCLUDE (id_equipo, id_usuario, descripcion_falla, observaciones);
GO

CREATE INDEX IX_Reporte_Prioridad_Fecha
ON Reporte_Falla(prioridad, fecha_hora_reporte DESC)
INCLUDE (id_equipo, descripcion_falla, estado_reporte, observaciones);
GO
--===========================================================================
-- Índices auxiliares para optimizar consulta 13,14 y 15
--===========================================================================
CREATE INDEX IX_Mantenimiento_Fecha
ON Mantenimiento(fecha_hora_mantenimiento DESC)
INCLUDE (
    id_equipo,
    id_tecnico,
    id_reporte,
    tipo_mantenimiento,
    descripcion_mantenimiento,
    resultado_mantenimiento,
    estado_mantenimiento
);
GO

CREATE INDEX IX_Mantenimiento_Equipo
ON Mantenimiento(id_equipo);
GO

CREATE INDEX IX_Historial_Equipo_Fecha
ON Historial_Equipo(id_equipo, fecha_hora_evento DESC)
INCLUDE (tipo_evento, descripcion_evento, estado_anterior, estado_nuevo);
GO