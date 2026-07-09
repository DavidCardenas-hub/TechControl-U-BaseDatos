--===========================================================================
--Consultas a la base de datos Relacional
--===========================================================================
USE unitrack_sql;
GO
--===========================================================================
-- Consulta 1: Listar equipos disponibles
--===========================================================================
SELECT 
    e.codigo_patrimonial,
    te.nombre_tipo,
    e.marca,
    e.modelo,
    ee.nombre_estado,
    u.nombre_ubicacion,
    u.tipo_ubicacion
FROM Equipo e
INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
INNER JOIN Estado_Equipo ee ON e.id_estado_equipo = ee.id_estado_equipo
INNER JOIN Ubicacion u ON e.id_ubicacion = u.id_ubicacion
WHERE ee.nombre_estado = 'disponible'
ORDER BY te.nombre_tipo, e.codigo_patrimonial;
GO
--===========================================================================
-- Consulta 2: Contar equipos por estado
--===========================================================================
SELECT 
    ee.nombre_estado AS estado_equipo,
    COUNT(e.id_equipo) AS total_equipos
FROM Estado_Equipo ee
LEFT JOIN Equipo e ON ee.id_estado_equipo = e.id_estado_equipo
GROUP BY ee.nombre_estado
ORDER BY total_equipos DESC;
GO
--===========================================================================
-- Consulta 3: Procedimiento para buscar equipos por estado
--===========================================================================
CREATE OR ALTER PROCEDURE usp_EquiposPorEstado
    @estado VARCHAR(30)
AS
BEGIN
    SELECT 
        e.codigo_patrimonial,
        te.nombre_tipo,
        e.marca,
        e.modelo,
        ee.nombre_estado,
        u.nombre_ubicacion
    FROM Equipo e
    INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
    INNER JOIN Estado_Equipo ee ON e.id_estado_equipo = ee.id_estado_equipo
    INNER JOIN Ubicacion u ON e.id_ubicacion = u.id_ubicacion
    WHERE ee.nombre_estado = @estado
    ORDER BY e.codigo_patrimonial;
END;
GO

EXEC usp_EquiposPorEstado 'disponible';
GO
--===========================================================================
-- Consulta 4: Listar préstamos activos o retrasados
--===========================================================================
SELECT 
    p.id_prestamo,
    u.codigo_usuario,
    u.nombre_usuario + ' ' + u.apellido_usuario AS usuario,
    e.codigo_patrimonial,
    te.nombre_tipo,
    p.fecha_hora_prestamo,
    p.fecha_hora_devolucion_estimada,
    p.estado_prestamo,
    DATEDIFF(DAY, p.fecha_hora_devolucion_estimada, GETDATE()) AS dias_desde_fecha_estimada
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Equipo e ON p.id_equipo = e.id_equipo
INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
WHERE p.estado_prestamo IN ('activo', 'retrasado')
ORDER BY p.fecha_hora_devolucion_estimada;
GO
--===========================================================================
-- Consulta 5: Función para calcular días de retraso
--===========================================================================
CREATE OR ALTER FUNCTION fn_DiasRetrasoPrestamo
(
    @fecha_estimada DATETIME,
    @fecha_referencia DATETIME
)
RETURNS INT
AS
BEGIN
    DECLARE @dias INT;

    SET @dias = DATEDIFF(DAY, @fecha_estimada, @fecha_referencia);

    IF @dias < 0
        SET @dias = 0;

    RETURN @dias;
END;
GO

SELECT 
    p.id_prestamo,
    u.codigo_usuario,
    u.nombre_usuario + ' ' + u.apellido_usuario AS usuario,
    e.codigo_patrimonial,
    p.estado_prestamo,
    p.fecha_hora_devolucion_estimada,
    dbo.fn_DiasRetrasoPrestamo(p.fecha_hora_devolucion_estimada, GETDATE()) AS dias_retraso
FROM Prestamo p
INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
INNER JOIN Equipo e ON p.id_equipo = e.id_equipo
WHERE p.estado_prestamo IN ('activo', 'retrasado');
GO
--===========================================================================
-- Consulta 6: Procedimiento para consultar préstamos por usuario
--===========================================================================
CREATE OR ALTER PROCEDURE usp_PrestamosPorUsuario
    @codigo_usuario VARCHAR(10)
AS
BEGIN
    SELECT 
        p.id_prestamo,
        u.codigo_usuario,
        u.nombre_usuario + ' ' + u.apellido_usuario AS usuario,
        e.codigo_patrimonial,
        te.nombre_tipo,
        p.fecha_hora_prestamo,
        p.fecha_hora_devolucion_estimada,
        p.fecha_hora_devolucion_real,
        p.estado_prestamo,
        p.estado_devolucion,
        p.observaciones
    FROM Prestamo p
    INNER JOIN Usuario u ON p.id_usuario = u.id_usuario
    INNER JOIN Equipo e ON p.id_equipo = e.id_equipo
    INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
    WHERE u.codigo_usuario = @codigo_usuario
    ORDER BY p.fecha_hora_prestamo DESC;
END;
GO

EXEC usp_PrestamosPorUsuario 'U2026001';
GO
--===========================================================================
-- Consulta 7: Listar reservas por rango de fechas
--===========================================================================
CREATE OR ALTER PROCEDURE usp_ReservasPorRangoFechas
    @fecha_inicio DATETIME,
    @fecha_fin DATETIME
AS
BEGIN
    SELECT 
        r.id_reserva,
        u.codigo_usuario,
        u.nombre_usuario + ' ' + u.apellido_usuario AS usuario,
        e.codigo_patrimonial,
        te.nombre_tipo,
        r.fecha_hora_inicio,
        r.fecha_hora_fin,
        r.estado_reserva,
        r.motivo_reserva
    FROM Reserva r
    INNER JOIN Usuario u ON r.id_usuario = u.id_usuario
    INNER JOIN Equipo e ON r.id_equipo = e.id_equipo
    INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
    WHERE r.fecha_hora_inicio >= @fecha_inicio
      AND r.fecha_hora_fin <= @fecha_fin
    ORDER BY r.fecha_hora_inicio;
END;
GO

EXEC usp_ReservasPorRangoFechas 
    '2026-05-10T00:00:00', 
    '2026-05-24T23:59:59';
GO
--===========================================================================
-- Consulta 8: Detectar reservas que se cruzan con un horario
--===========================================================================
DECLARE @id_equipo INT = 4;
DECLARE @fecha_inicio DATETIME = '2026-05-11T08:30:00';
DECLARE @fecha_fin DATETIME = '2026-05-11T10:00:00';

SELECT 
    r.id_reserva,
    e.codigo_patrimonial,
    u.codigo_usuario,
    u.nombre_usuario + ' ' + u.apellido_usuario AS usuario,
    r.fecha_hora_inicio,
    r.fecha_hora_fin,
    r.estado_reserva
FROM Reserva r
INNER JOIN Equipo e ON r.id_equipo = e.id_equipo
INNER JOIN Usuario u ON r.id_usuario = u.id_usuario
WHERE r.id_equipo = @id_equipo
  AND r.estado_reserva IN ('activa', 'finalizada')
  AND @fecha_inicio < r.fecha_hora_fin
  AND @fecha_fin > r.fecha_hora_inicio;
GO
--===========================================================================
-- Consulta 9: Función para calcular duración de una reserva
--===========================================================================
CREATE OR ALTER FUNCTION fn_DuracionReservaMinutos
(
    @fecha_inicio DATETIME,
    @fecha_fin DATETIME
)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(MINUTE, @fecha_inicio, @fecha_fin);
END;
GO

SELECT 
    r.id_reserva,
    u.codigo_usuario,
    e.codigo_patrimonial,
    r.fecha_hora_inicio,
    r.fecha_hora_fin,
    dbo.fn_DuracionReservaMinutos(r.fecha_hora_inicio, r.fecha_hora_fin) AS duracion_minutos,
    r.estado_reserva
FROM Reserva r
INNER JOIN Usuario u ON r.id_usuario = u.id_usuario
INNER JOIN Equipo e ON r.id_equipo = e.id_equipo
ORDER BY r.fecha_hora_inicio;
GO
--===========================================================================
--Consulta 10: Reportes de falla pendientes o en 
--===========================================================================
SELECT 
    rf.id_reporte,
    e.codigo_patrimonial,
    te.nombre_tipo,
    u.codigo_usuario,
    u.nombre_usuario + ' ' + u.apellido_usuario AS usuario_reporta,
    rf.descripcion_falla,
    rf.fecha_hora_reporte,
    rf.estado_reporte,
    rf.prioridad,
    ub.nombre_ubicacion
FROM Reporte_Falla rf
INNER JOIN Equipo e ON rf.id_equipo = e.id_equipo
INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
INNER JOIN Usuario u ON rf.id_usuario = u.id_usuario
INNER JOIN Ubicacion ub ON e.id_ubicacion = ub.id_ubicacion
WHERE rf.estado_reporte IN ('pendiente', 'en revision')
ORDER BY 
    CASE rf.prioridad
        WHEN 'alta' THEN 1
        WHEN 'media' THEN 2
        WHEN 'baja' THEN 3
    END,
    rf.fecha_hora_reporte;
GO
--===========================================================================
-- Consulta 11: Contar reportes de falla por prioridad y estado
--===========================================================================
SELECT 
    prioridad,
    estado_reporte,
    COUNT(*) AS total_reportes
FROM Reporte_Falla
GROUP BY prioridad, estado_reporte
ORDER BY 
    CASE prioridad
        WHEN 'alta' THEN 1
        WHEN 'media' THEN 2
        WHEN 'baja' THEN 3
    END,
    estado_reporte;
GO
--===========================================================================
-- Consulta 12: Procedimiento para consultar reportes por prioridad
--===========================================================================
CREATE OR ALTER PROCEDURE usp_ReportesFallaPorPrioridad
    @prioridad VARCHAR(20)
AS
BEGIN
    SELECT 
        rf.id_reporte,
        e.codigo_patrimonial,
        te.nombre_tipo,
        rf.descripcion_falla,
        rf.fecha_hora_reporte,
        rf.estado_reporte,
        rf.prioridad,
        rf.observaciones
    FROM Reporte_Falla rf
    INNER JOIN Equipo e ON rf.id_equipo = e.id_equipo
    INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
    WHERE rf.prioridad = @prioridad
    ORDER BY rf.fecha_hora_reporte DESC;
END;
GO

EXEC usp_ReportesFallaPorPrioridad 'alta';
GO
--===========================================================================
-- Consulta 13: Listar mantenimientos con técnico, equipo y reporte asociado
--===========================================================================
SELECT 
    m.id_mantenimiento,
    e.codigo_patrimonial,
    te.nombre_tipo,
    t.nombre_tecnico + ' ' + t.apellido_tecnico AS tecnico_responsable,
    t.especialidad,
    rf.descripcion_falla,
    m.fecha_hora_mantenimiento,
    m.tipo_mantenimiento,
    m.descripcion_mantenimiento,
    m.resultado_mantenimiento,
    m.estado_mantenimiento
FROM Mantenimiento m
INNER JOIN Equipo e ON m.id_equipo = e.id_equipo
INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
INNER JOIN Tecnico t ON m.id_tecnico = t.id_tecnico
LEFT JOIN Reporte_Falla rf ON m.id_reporte = rf.id_reporte
ORDER BY m.fecha_hora_mantenimiento DESC;
GO
--===========================================================================
-- Consulta 14: Función para contar mantenimientos por equipo
--===========================================================================
CREATE OR ALTER FUNCTION fn_TotalMantenimientosEquipo
(
    @id_equipo INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total INT;

    SELECT @total = COUNT(*)
    FROM Mantenimiento
    WHERE id_equipo = @id_equipo;

    RETURN @total;
END;
GO

SELECT 
    e.id_equipo,
    e.codigo_patrimonial,
    te.nombre_tipo,
    e.marca,
    e.modelo,
    dbo.fn_TotalMantenimientosEquipo(e.id_equipo) AS total_mantenimientos
FROM Equipo e
INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
ORDER BY total_mantenimientos DESC;
GO
--===========================================================================
-- Consulta 15: Procedimiento para consultar historial de un equipo
--===========================================================================
CREATE OR ALTER PROCEDURE usp_HistorialPorEquipo
    @codigo_patrimonial VARCHAR(30)
AS
BEGIN
    SELECT 
        e.codigo_patrimonial,
        te.nombre_tipo,
        h.tipo_evento,
        h.descripcion_evento,
        h.fecha_hora_evento,
        h.estado_anterior,
        h.estado_nuevo
    FROM Historial_Equipo h
    INNER JOIN Equipo e ON h.id_equipo = e.id_equipo
    INNER JOIN Tipo_Equipo te ON e.id_tipo_equipo = te.id_tipo_equipo
    WHERE e.codigo_patrimonial = @codigo_patrimonial
    ORDER BY h.fecha_hora_evento DESC;
END;
GO

EXEC usp_HistorialPorEquipo 'EQ-0001';
GO