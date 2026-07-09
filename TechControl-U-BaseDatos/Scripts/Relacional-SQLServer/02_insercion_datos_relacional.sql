-- Insercion de datos para la base de datos relacional unitrack_sql
USE unitrack_sql;
GO

-- ======================================================
-- 1. INSERCIÓN DE ROLES
-- Tabla limitada por los roles permitidos
-- ======================================================

INSERT INTO Rol (nombre_rol) VALUES
('estudiante'),
('docente'),
('administrativo'),
('tecnico');
GO

-- ======================================================
-- 2. INSERCIÓN DE TIPOS DE EQUIPO
-- Tabla de catálogo
-- ======================================================

INSERT INTO Tipo_Equipo (nombre_tipo, descripcion_tipo) VALUES
('computadora', 'Computadora de escritorio para laboratorios y aulas.'),
('laptop', 'Equipo portátil para préstamo académico.'),
('ipad', 'Tableta para uso académico y actividades de aprendizaje.'),
('proyector', 'Equipo multimedia para clases y exposiciones.'),
('impresora', 'Equipo de impresión para uso institucional.'),
('router', 'Equipo de conectividad para redes académicas.'),
('accesorio', 'Periféricos y accesorios tecnológicos.');
GO

-- ======================================================
-- 3. INSERCIÓN DE ESTADOS DE EQUIPO
-- Tabla limitada por los estados permitidos
-- ======================================================

INSERT INTO Estado_Equipo (nombre_estado) VALUES
('disponible'),
('prestado'),
('reservado'),
('en mantenimiento'),
('fuera de servicio');
GO

-- ======================================================
-- 4. INSERCIÓN DE UBICACIONES - 15 REGISTROS
-- ======================================================

INSERT INTO Ubicacion (nombre_ubicacion, tipo_ubicacion, descripcion_ubicacion) VALUES
('Biblioteca Central - Piso 1', 'biblioteca', 'Zona de préstamo de laptops y tablets.'),
('Biblioteca Central - Piso 2', 'biblioteca', 'Área de estudio silencioso.'),
('Aula A-101', 'aula', 'Aula para clases teóricas.'),
('Aula A-204', 'aula', 'Aula equipada con recursos multimedia.'),
('Aula B-305', 'aula', 'Aula para sesiones de laboratorio teórico.'),
('Laboratorio 301', 'laboratorio', 'Laboratorio de programación.'),
('Laboratorio 302', 'laboratorio', 'Laboratorio de redes y soporte.'),
('Laboratorio 401', 'laboratorio', 'Laboratorio de base de datos.'),
('Laboratorio 402', 'laboratorio', 'Laboratorio de diseño de software.'),
('Cubículo Docente 01', 'cubiculo', 'Cubículo asignado a docentes.'),
('Cubículo Docente 02', 'cubiculo', 'Espacio privado para asesorías.'),
('Cubículo Investigación 05', 'cubiculo', 'Área de investigación tecnológica.'),
('Almacén Tecnológico Principal', 'almacen', 'Depósito principal de equipos.'),
('Almacén de Soporte Técnico', 'almacen', 'Área de revisión y reparación.'),
('Almacén de Accesorios', 'almacen', 'Depósito de periféricos y accesorios.');
GO

-- ======================================================
-- 5. INSERCIÓN DE SOFTWARE - 15 REGISTROS
-- ======================================================

INSERT INTO Software (nombre_software, version_software, descripcion_software) VALUES
('Windows 11 Education', '23H2', 'Sistema operativo académico.'),
('macOS Sequoia', '15.0', 'Sistema operativo para equipos Apple.'),
('Microsoft Office 365', '2026', 'Suite de productividad académica.'),
('Visual Studio Code', '1.92', 'Editor de código fuente.'),
('SQL Server Management Studio', '20.0', 'Herramienta de administración de SQL Server.'),
('MongoDB Compass', '1.44', 'Herramienta gráfica para MongoDB.'),
('Google Chrome', '125', 'Navegador web.'),
('Mozilla Firefox', '126', 'Navegador web alternativo.'),
('Adobe Acrobat Reader', '2026', 'Lector de documentos PDF.'),
('Adobe Creative Cloud', '26.0', 'Herramientas de diseño.'),
('Python', '3.12', 'Lenguaje de programación.'),
('Java JDK', '21', 'Kit de desarrollo Java.'),
('Packet Tracer', '8.2', 'Simulador de redes.'),
('Power BI Desktop', '2.12', 'Herramienta de análisis de datos.'),
('AutoCAD Student', '2026', 'Software de diseño técnico.');
GO

-- ======================================================
-- 6. INSERCIÓN DE TÉCNICOS - 15 REGISTROS
-- ======================================================

INSERT INTO Tecnico (nombre_tecnico, apellido_tecnico, correo_tecnico, especialidad) VALUES
('Franco', 'Huamán', 'franco.huaman@soporte.edu.pe', 'Soporte de hardware'),
('Diana', 'Salazar', 'diana.salazar@soporte.edu.pe', 'Soporte de software'),
('Miguel', 'Lozano', 'miguel.lozano@soporte.edu.pe', 'Redes y conectividad'),
('Marcos', 'Soto', 'marcos.soto@soporte.edu.pe', 'Mantenimiento preventivo'),
('Elena', 'Ríos', 'elena.rios@soporte.edu.pe', 'Equipos Apple'),
('Patricia', 'Quispe', 'patricia.quispe@soporte.edu.pe', 'Soporte de periféricos'),
('Renato', 'Campos', 'renato.campos@soporte.edu.pe', 'Base de datos'),
('Claudia', 'Mendoza', 'claudia.mendoza@soporte.edu.pe', 'Sistemas operativos'),
('Oscar', 'Vega', 'oscar.vega@soporte.edu.pe', 'Reparación de laptops'),
('Daniela', 'Ponce', 'daniela.ponce@soporte.edu.pe', 'Soporte multimedia'),
('Hugo', 'Castillo', 'hugo.castillo@soporte.edu.pe', 'Infraestructura tecnológica'),
('Rosa', 'Navarro', 'rosa.navarro@soporte.edu.pe', 'Mantenimiento correctivo'),
('Kevin', 'Morales', 'kevin.morales@soporte.edu.pe', 'Instalación de software'),
('Andrea', 'López', 'andrea.lopez@soporte.edu.pe', 'Soporte a usuarios'),
('Gustavo', 'Reyes', 'gustavo.reyes@soporte.edu.pe', 'Gestión de inventario tecnológico');
GO

-- ======================================================
-- 7. INSERCIÓN DE USUARIOS - 15 REGISTROS
-- ======================================================

INSERT INTO Usuario (id_rol, nombre_usuario, apellido_usuario, codigo_usuario, correo_usuario, telefono_usuario) VALUES
(1, 'Ángel', 'Cárdenas', 'U2026001', 'angel.cardenas@universidad.edu.pe', '987654321'),
(1, 'María', 'Torres', 'U2026002', 'maria.torres@universidad.edu.pe', '912345678'),
(1, 'Luis', 'Ramírez', 'U2026003', 'luis.ramirez@universidad.edu.pe', '923456789'),
(1, 'Lucía', 'Fernández', 'U2026004', 'lucia.fernandez@universidad.edu.pe', '934567890'),
(1, 'Carlos', 'Medina', 'U2026005', 'carlos.medina@universidad.edu.pe', '945678901'),
(2, 'Sofía', 'Castro', 'D2026001', 'sofia.castro@universidad.edu.pe', '956789012'),
(2, 'Roberto', 'Gómez', 'D2026002', 'roberto.gomez@universidad.edu.pe', '967890123'),
(2, 'Gabriela', 'Torres', 'D2026003', 'gabriela.torres@universidad.edu.pe', '978901234'),
(2, 'Andrés', 'Silva', 'D2026004', 'andres.silva@universidad.edu.pe', '989012345'),
(3, 'Valeria', 'Rojas', 'A2026001', 'valeria.rojas@universidad.edu.pe', '990123456'),
(3, 'Jorge', 'Paredes', 'A2026002', 'jorge.paredes@universidad.edu.pe', '901234567'),
(4, 'Franco', 'Huamán', 'T2026001', 'franco.huaman@universidad.edu.pe', '912789456'),
(4, 'Diana', 'Salazar', 'T2026002', 'diana.salazar@universidad.edu.pe', '913456789'),
(4, 'Miguel', 'Lozano', 'T2026003', 'miguel.lozano@universidad.edu.pe', '914567890'),
(1, 'Camila', 'Vargas', 'U2026006', 'camila.vargas@universidad.edu.pe', '915678901');
GO

-- ======================================================
-- 8. INSERCIÓN DE EQUIPOS - 15 REGISTROS
-- ======================================================

INSERT INTO Equipo (id_tipo_equipo, id_estado_equipo, id_ubicacion, codigo_patrimonial, marca, modelo, numero_serie) VALUES
(1, 1, 6, 'EQ-0001', 'Lenovo', 'ThinkCentre M70q', 'SN-LEN-0001'),
(2, 2, 1, 'EQ-0002', 'HP', 'ProBook 440', 'SN-HP-0002'),
(3, 1, 2, 'EQ-0003', 'Apple', 'iPad 10th Gen', 'SN-APP-0003'),
(4, 3, 4, 'EQ-0004', 'Epson', 'PowerLite X49', 'SN-EPS-0004'),
(5, 4, 14, 'EQ-0005', 'Canon', 'ImageCLASS', 'SN-CAN-0005'),
(1, 1, 7, 'EQ-0006', 'Dell', 'OptiPlex 7090', 'SN-DEL-0006'),
(2, 1, 8, 'EQ-0007', 'Lenovo', 'ThinkPad E14', 'SN-LEN-0007'),
(4, 5, 9, 'EQ-0008', 'Epson', 'PowerLite W49', 'SN-EPS-0008'),
(6, 1, 13, 'EQ-0009', 'Cisco', 'RV340', 'SN-CIS-0009'),
(1, 4, 6, 'EQ-0010', 'HP', 'EliteDesk 800', 'SN-HP-0010'),
(2, 1, 1, 'EQ-0011', 'Asus', 'Vivobook 15', 'SN-ASU-0011'),
(3, 3, 2, 'EQ-0012', 'Apple', 'iPad Air', 'SN-APP-0012'),
(4, 1, 3, 'EQ-0013', 'BenQ', 'MS550', 'SN-BEN-0013'),
(1, 2, 7, 'EQ-0014', 'Acer', 'Veriton X', 'SN-ACE-0014'),
(2, 1, 10, 'EQ-0015', 'Dell', 'Latitude 5420', 'SN-DEL-0015');
GO

-- ======================================================
-- 9. INSERCIÓN DE EQUIPO_SOFTWARE - 15 REGISTROS
-- ======================================================

INSERT INTO Equipo_Software (id_equipo, id_software, fecha_instalacion) VALUES
(1, 1, '2026-04-01T08:10:00'),
(1, 4, '2026-04-01T08:20:00'),
(2, 3, '2026-04-02T08:35:00'),
(3, 2, '2026-04-03T09:05:00'),
(4, 7, '2026-04-04T09:40:00'),
(5, 9, '2026-04-05T10:15:00'),
(6, 5, '2026-04-06T10:50:00'),
(7, 11, '2026-04-07T11:20:00'),
(8, 7, '2026-04-08T11:55:00'),
(9, 13, '2026-04-09T12:30:00'),
(10, 6, '2026-04-10T13:05:00'),
(11, 3, '2026-04-11T13:45:00'),
(12, 2, '2026-04-12T14:20:00'),
(13, 10, '2026-04-13T15:00:00'),
(15, 12, '2026-04-15T16:10:00');
GO

-- ======================================================
-- 10. INSERCIÓN DE PRÉSTAMOS - 15 REGISTROS
-- ======================================================

INSERT INTO Prestamo (
    id_usuario,
    id_equipo,
    fecha_hora_prestamo,
    fecha_hora_devolucion_estimada,
    fecha_hora_devolucion_real,
    estado_prestamo,
    estado_devolucion,
    observaciones
) VALUES
(1, 2, '2026-05-01T08:15:00', '2026-05-01T18:00:00', '2026-05-01T17:30:00', 'devuelto', 'devuelto', 'Equipo devuelto en buen estado.'),
(2, 3, '2026-05-02T08:50:00', '2026-05-02T18:00:00', NULL, 'activo', 'pendiente', 'Préstamo activo para actividad académica.'),
(3, 4, '2026-05-03T09:25:00', '2026-05-03T18:00:00', NULL, 'retrasado', 'pendiente', 'Equipo pendiente de devolución.'),
(4, 5, '2026-05-04T10:10:00', '2026-05-04T18:00:00', NULL, 'cancelado', NULL, 'Préstamo cancelado por mantenimiento.'),
(5, 6, '2026-05-05T10:45:00', '2026-05-05T18:00:00', '2026-05-05T17:20:00', 'devuelto', 'devuelto con observacion', 'Equipo devuelto con observación menor.'),
(6, 7, '2026-05-06T11:30:00', '2026-05-06T18:00:00', NULL, 'activo', 'pendiente', 'Uso en clase de laboratorio.'),
(7, 8, '2026-05-07T12:05:00', '2026-05-07T18:00:00', '2026-05-07T17:45:00', 'devuelto', 'devuelto', 'Equipo devuelto correctamente.'),
(8, 9, '2026-05-08T12:40:00', '2026-05-08T18:00:00', NULL, 'retrasado', 'pendiente', 'Devolución fuera del horario estimado.'),
(9, 10, '2026-05-09T13:20:00', '2026-05-09T18:00:00', NULL, 'activo', 'pendiente', 'Equipo asignado para exposición.'),
(10, 11, '2026-05-10T14:00:00', '2026-05-10T18:00:00', '2026-05-10T17:10:00', 'devuelto', 'devuelto', 'Equipo devuelto sin incidencias.'),
(11, 12, '2026-05-11T14:35:00', '2026-05-11T18:00:00', NULL, 'cancelado', NULL, 'Reserva previa del equipo.'),
(12, 13, '2026-05-12T15:10:00', '2026-05-12T18:00:00', NULL, 'activo', 'pendiente', 'Préstamo para soporte técnico.'),
(13, 14, '2026-05-13T15:45:00', '2026-05-13T18:00:00', '2026-05-13T17:40:00', 'devuelto', 'devuelto', 'Equipo devuelto por técnico.'),
(14, 15, '2026-05-14T16:20:00', '2026-05-14T18:00:00', NULL, 'retrasado', 'pendiente', 'Equipo aún no devuelto.'),
(15, 1, '2026-05-15T16:55:00', '2026-05-15T18:00:00', NULL, 'activo', 'pendiente', 'Uso académico individual.');
GO

-- ======================================================
-- 11. INSERCIÓN DE RESERVAS - 15 REGISTROS
-- ======================================================

INSERT INTO Reserva (
    id_usuario,
    id_equipo,
    fecha_hora_inicio,
    fecha_hora_fin,
    estado_reserva,
    motivo_reserva
) VALUES
(4, 3, '2026-05-10T07:30:00', '2026-05-10T09:00:00', 'activa', 'Reserva para clase práctica.'),
(5, 4, '2026-05-11T08:00:00', '2026-05-11T09:30:00', 'finalizada', 'Uso de proyector en aula.'),
(6, 5, '2026-05-12T08:45:00', '2026-05-12T10:15:00', 'cancelada', 'Reserva cancelada por mantenimiento.'),
(7, 6, '2026-05-13T09:15:00', '2026-05-13T10:45:00', 'vencida', 'Reserva no utilizada.'),
(8, 7, '2026-05-14T10:00:00', '2026-05-14T11:30:00', 'activa', 'Actividad académica programada.'),
(9, 8, '2026-05-15T10:30:00', '2026-05-15T12:00:00', 'finalizada', 'Práctica de laboratorio.'),
(10, 9, '2026-05-16T11:15:00', '2026-05-16T12:45:00', 'activa', 'Configuración de red.'),
(11, 10, '2026-05-17T12:00:00', '2026-05-17T13:30:00', 'cancelada', 'Equipo no disponible.'),
(12, 11, '2026-05-18T13:00:00', '2026-05-18T14:30:00', 'finalizada', 'Soporte técnico programado.'),
(13, 12, '2026-05-19T13:45:00', '2026-05-19T15:15:00', 'vencida', 'Usuario no asistió.'),
(14, 13, '2026-05-20T14:30:00', '2026-05-20T16:00:00', 'activa', 'Exposición académica.'),
(15, 14, '2026-05-21T15:15:00', '2026-05-21T16:45:00', 'finalizada', 'Uso de equipo en laboratorio.'),
(1, 15, '2026-05-22T16:00:00', '2026-05-22T17:30:00', 'cancelada', 'Equipo reportado con falla.'),
(2, 1, '2026-05-23T16:45:00', '2026-05-23T18:15:00', 'activa', 'Trabajo grupal.'),
(3, 2, '2026-05-24T17:30:00', '2026-05-24T19:00:00', 'finalizada', 'Uso de laptop para investigación.');
GO

-- ======================================================
-- 12. INSERCIÓN DE REPORTES DE FALLA - 15 REGISTROS
-- ======================================================

INSERT INTO Reporte_Falla (
    id_equipo,
    id_usuario,
    descripcion_falla,
    fecha_hora_reporte,
    estado_reporte,
    prioridad,
    observaciones
) VALUES
(1, 1, 'El equipo no enciende correctamente.', '2026-06-01T08:05:00', 'pendiente', 'alta', 'Se requiere revisión urgente.'),
(2, 2, 'El teclado presenta fallas en algunas teclas.', '2026-06-02T08:40:00', 'en revision', 'media', 'Falla reportada durante préstamo.'),
(3, 3, 'El equipo funciona lento durante el uso académico.', '2026-06-03T09:10:00', 'atendido', 'baja', 'Se realizó revisión inicial.'),
(4, 4, 'El proyector no muestra imagen.', '2026-06-04T09:55:00', 'cerrado', 'alta', 'Se validó cable HDMI.'),
(5, 5, 'La impresora no reconoce papel.', '2026-06-05T10:25:00', 'pendiente', 'media', 'Posible problema de sensor.'),
(6, 6, 'La pantalla presenta parpadeos constantes.', '2026-06-06T11:05:00', 'en revision', 'baja', 'Requiere diagnóstico.'),
(7, 7, 'El mouse no responde correctamente.', '2026-06-07T11:45:00', 'atendido', 'alta', 'Se cambió periférico.'),
(8, 8, 'El sistema operativo demora en iniciar.', '2026-06-08T12:20:00', 'cerrado', 'media', 'Se optimizó inicio del sistema.'),
(9, 9, 'El router pierde conexión intermitentemente.', '2026-06-09T13:10:00', 'pendiente', 'baja', 'Revisar configuración.'),
(10, 10, 'El equipo se apaga inesperadamente.', '2026-06-10T13:55:00', 'en revision', 'alta', 'Posible problema eléctrico.'),
(11, 11, 'No se encuentra instalado el software requerido.', '2026-06-11T14:25:00', 'atendido', 'media', 'Pendiente de instalación.'),
(12, 12, 'El audio del equipo no funciona.', '2026-06-12T15:05:00', 'cerrado', 'baja', 'Se revisó controlador de audio.'),
(13, 13, 'El puerto HDMI no responde.', '2026-06-13T15:50:00', 'pendiente', 'alta', 'Revisar puerto físico.'),
(14, 14, 'El equipo presenta sobrecalentamiento.', '2026-06-14T16:30:00', 'en revision', 'media', 'Requiere limpieza interna.'),
(15, 15, 'El cargador presenta falso contacto.', '2026-06-15T17:05:00', 'atendido', 'baja', 'Se recomendó reemplazo.');
GO

-- ======================================================
-- 13. INSERCIÓN DE MANTENIMIENTOS - 15 REGISTROS
-- ======================================================

INSERT INTO Mantenimiento (
    id_equipo,
    id_tecnico,
    id_reporte,
    fecha_hora_mantenimiento,
    tipo_mantenimiento,
    descripcion_mantenimiento,
    resultado_mantenimiento,
    estado_mantenimiento
) VALUES
(1, 1, 1, '2026-06-05T08:30:00', 'correctivo', 'Revisión de encendido y fuente de poder.', 'Equipo reparado correctamente.', 'finalizado'),
(2, 2, 2, '2026-06-06T09:00:00', 'correctivo', 'Revisión de teclado integrado.', 'Equipo requiere seguimiento adicional.', 'en proceso'),
(3, 3, 3, '2026-06-07T09:45:00', 'preventivo', 'Limpieza de archivos temporales y revisión general.', 'Equipo operativo después de revisión.', 'programado'),
(4, 4, 4, '2026-06-08T10:20:00', 'correctivo', 'Revisión de conexión HDMI del proyector.', 'Se reemplazó accesorio defectuoso.', 'finalizado'),
(5, 5, 5, '2026-06-09T11:00:00', 'correctivo', 'Revisión de bandeja y sensor de papel.', 'Se actualizó configuración de impresión.', 'cancelado'),
(6, 6, 6, '2026-06-10T11:40:00', 'preventivo', 'Revisión de pantalla y conexiones internas.', 'Se verificó funcionamiento general del equipo.', 'finalizado'),
(7, 7, 7, '2026-06-11T12:15:00', 'correctivo', 'Cambio de mouse defectuoso.', 'Se corrigió problema de periférico.', 'en proceso'),
(8, 8, 8, '2026-06-12T13:00:00', 'preventivo', 'Optimización del sistema operativo.', 'Se realizó mantenimiento preventivo completo.', 'programado'),
(9, 9, 9, '2026-06-13T13:35:00', 'correctivo', 'Revisión de conectividad del router.', 'Se derivó equipo a revisión avanzada.', 'finalizado'),
(10, 10, 10, '2026-06-14T14:10:00', 'correctivo', 'Revisión de apagado inesperado.', 'Se restauró configuración del sistema.', 'finalizado'),
(11, 11, 11, '2026-06-15T14:50:00', 'preventivo', 'Instalación de software académico.', 'Se validó instalación del software.', 'en proceso'),
(12, 12, 12, '2026-06-16T15:25:00', 'correctivo', 'Revisión de controlador de audio.', 'Se corrigió el error de audio.', 'programado'),
(13, 13, 13, '2026-06-17T16:05:00', 'correctivo', 'Revisión del puerto HDMI.', 'Se revisó cableado y conexiones.', 'finalizado'),
(14, 14, 14, '2026-06-18T16:40:00', 'preventivo', 'Limpieza interna por sobrecalentamiento.', 'Equipo quedó fuera de servicio temporalmente.', 'cancelado'),
(15, 15, 15, '2026-06-19T17:15:00', 'correctivo', 'Revisión de cargador y puerto de carga.', 'Se recomendó reemplazo de cargador.', 'finalizado');
GO

-- ======================================================
-- 14. INSERCIÓN DE HISTORIAL DE EQUIPO - 15 REGISTROS
-- ======================================================

INSERT INTO Historial_Equipo (
    id_equipo,
    tipo_evento,
    descripcion_evento,
    fecha_hora_evento,
    estado_anterior,
    estado_nuevo
) VALUES
(1, 'prestamo', 'Equipo prestado para actividad académica.', '2026-07-01T07:50:00', 'disponible', 'prestado'),
(2, 'reserva', 'Equipo reservado por usuario para clase.', '2026-07-02T08:25:00', 'disponible', 'reservado'),
(3, 'reporte falla', 'Se registró una falla de lentitud en el equipo.', '2026-07-03T09:05:00', 'prestado', 'en mantenimiento'),
(4, 'mantenimiento', 'Equipo revisado por falla de proyección.', '2026-07-04T09:35:00', 'en mantenimiento', 'disponible'),
(5, 'cambio estado', 'Equipo cambiado a estado de mantenimiento.', '2026-07-05T10:10:00', 'disponible', 'en mantenimiento'),
(6, 'prestamo', 'Equipo asignado a docente para sesión práctica.', '2026-07-06T10:55:00', 'disponible', 'prestado'),
(7, 'reserva', 'Reserva generada para uso en laboratorio.', '2026-07-07T11:30:00', 'disponible', 'reservado'),
(8, 'reporte falla', 'Se registró falla de inicio del sistema.', '2026-07-08T12:10:00', 'disponible', 'en mantenimiento'),
(9, 'mantenimiento', 'Revisión técnica de conectividad.', '2026-07-09T12:45:00', 'en mantenimiento', 'disponible'),
(10, 'cambio estado', 'Equipo marcado como fuera de servicio.', '2026-07-10T13:25:00', 'en mantenimiento', 'fuera de servicio'),
(11, 'prestamo', 'Equipo prestado para exposición académica.', '2026-07-11T14:05:00', 'disponible', 'prestado'),
(12, 'reserva', 'Equipo reservado para investigación.', '2026-07-12T14:45:00', 'disponible', 'reservado'),
(13, 'reporte falla', 'Se reportó falla en puerto HDMI.', '2026-07-13T15:20:00', 'disponible', 'en mantenimiento'),
(14, 'mantenimiento', 'Mantenimiento preventivo por sobrecalentamiento.', '2026-07-14T16:00:00', 'prestado', 'en mantenimiento'),
(15, 'cambio estado', 'Equipo restaurado a estado disponible.', '2026-07-15T16:40:00', 'en mantenimiento', 'disponible');
GO

-- ======================================================
-- 15. VERIFICACIÓN DE CANTIDAD DE REGISTROS
-- ======================================================

SELECT 'Rol' AS Tabla, COUNT(*) AS Total FROM Rol
UNION ALL
SELECT 'Tipo_Equipo', COUNT(*) FROM Tipo_Equipo
UNION ALL
SELECT 'Estado_Equipo', COUNT(*) FROM Estado_Equipo
UNION ALL
SELECT 'Ubicacion', COUNT(*) FROM Ubicacion
UNION ALL
SELECT 'Software', COUNT(*) FROM Software
UNION ALL
SELECT 'Tecnico', COUNT(*) FROM Tecnico
UNION ALL
SELECT 'Usuario', COUNT(*) FROM Usuario
UNION ALL
SELECT 'Equipo', COUNT(*) FROM Equipo
UNION ALL
SELECT 'Equipo_Software', COUNT(*) FROM Equipo_Software
UNION ALL
SELECT 'Prestamo', COUNT(*) FROM Prestamo
UNION ALL
SELECT 'Reserva', COUNT(*) FROM Reserva
UNION ALL
SELECT 'Reporte_Falla', COUNT(*) FROM Reporte_Falla
UNION ALL
SELECT 'Mantenimiento', COUNT(*) FROM Mantenimiento
UNION ALL
SELECT 'Historial_Equipo', COUNT(*) FROM Historial_Equipo;
GO