//=============================================================
// Selección de la base de datos "unitrack_nosql"
//=============================================================
use unitrack_nosql

//=============================================================
// Consulta 1: Obtener todos los equipos disponibles
//=============================================================
db.equipos.find(
  { estado_actual: "Disponible" },
  {
    _id: 0,
    codigo_patrimonial: 1,
    tipo_equipo: 1,
    marca: 1,
    modelo: 1,
    estado_actual: 1,
    ubicacion: 1
  }
)

//=============================================================
// Consulta 2: Contar equipos por estado actual 
//=============================================================
db.equipos.aggregate([
  {
    $group: {
      _id: "$estado_actual",
      total_equipos: { $sum: 1 }
    }
  },
  {
    $sort: {
      total_equipos: -1
    }
  }
])

//=============================================================
// Consulta 3: Listar préstamos con datos del usuario y del equipo
//=============================================================
db.prestamos.aggregate([
  {
    $lookup: {
      from: "usuarios",
      localField: "usuario_id",
      foreignField: "_id",
      as: "usuario"
    }
  },
  {
    $lookup: {
      from: "equipos",
      localField: "equipo_id",
      foreignField: "_id",
      as: "equipo"
    }
  },
  { $unwind: "$usuario" },
  { $unwind: "$equipo" },
  {
    $project: {
      _id: 0,
      estado_prestamo: 1,
      fecha_prestamo: {
        $dateToString: {
          format: "%d/%m/%Y %H:%M",
          date: "$fecha_hora_prestamo",
          timezone: "America/Lima"
        }
      },
      usuario: {
        codigo_usuario: "$usuario.codigo_usuario",
        nombres: "$usuario.nombres",
        apellidos: "$usuario.apellidos",
        rol: "$usuario.rol"
      },
      equipo: {
        codigo_patrimonial: "$equipo.codigo_patrimonial",
        tipo_equipo: "$equipo.tipo_equipo",
        marca: "$equipo.marca",
        modelo: "$equipo.modelo",
        estado_actual: "$equipo.estado_actual"
      }
    }
  }
])

//=============================================================
// Consulta 4: Obtener préstamos activos o retrasados
//=============================================================
db.prestamos.find(
  {
    estado_prestamo: { $in: ["Activo", "Retrasado"] }
  },
  {
    _id: 0,
    datos_usuario: 1,
    datos_equipo: 1,
    estado_prestamo: 1,
    fecha_hora_prestamo: 1,
    fecha_hora_devolucion_estimada: 1
  }
).sort({
  fecha_hora_devolucion_estimada: 1
})

//=============================================================
// Consulta 5: Consultar reservas activas
//=============================================================
db.reservas.find(
  {
    estado_reserva: "Activa"
  },
  {
    _id: 0,
    datos_usuario: 1,
    datos_equipo: 1,
    fecha_hora_inicio: 1,
    fecha_hora_fin: 1,
    estado_reserva: 1,
    motivo_reserva: 1
  }
).sort({
  fecha_hora_inicio: 1
})

//=============================================================
// Consulta 6: Obtener reportes de falla pendientes o en revisión
//=============================================================
db.reportes_falla.find(
  {
    estado_reporte: { $in: ["Pendiente", "En revisión"] }
  },
  {
    _id: 0,
    datos_equipo: 1,
    datos_usuario_reporta: 1,
    descripcion_falla: 1,
    fecha_hora_reporte: 1,
    estado_reporte: 1,
    prioridad: 1,
    ubicacion_reporte: 1
  }
).sort({
  prioridad: 1,
  fecha_hora_reporte: 1
})

//=============================================================
// Consulta 7: Contar reportes de falla por prioridad
//=============================================================
db.reportes_falla.aggregate([
  {
    $group: {
      _id: "$prioridad",
      total_reportes: { $sum: 1 }
    }
  },
  {
    $sort: {
      total_reportes: -1
    }
  }
])

//=============================================================
// Consulta 8: Listar mantenimientos con técnico, equipo y reporte asociado
//=============================================================
db.mantenimientos.aggregate([
  {
    $lookup: {
      from: "usuarios",
      localField: "tecnico_id",
      foreignField: "_id",
      as: "tecnico"
    }
  },
  {
    $lookup: {
      from: "equipos",
      localField: "equipo_id",
      foreignField: "_id",
      as: "equipo"
    }
  },
  {
    $lookup: {
      from: "reportes_falla",
      localField: "reporte_falla_id",
      foreignField: "_id",
      as: "reporte"
    }
  },
  { $unwind: "$tecnico" },
  { $unwind: "$equipo" },
  { $unwind: "$reporte" },
  {
    $project: {
      _id: 0,
      fecha_mantenimiento: {
        $dateToString: {
          format: "%d/%m/%Y %H:%M",
          date: "$fecha_hora_mantenimiento",
          timezone: "America/Lima"
        }
      },
      tipo_mantenimiento: 1,
      estado_mantenimiento: 1,
      resultado_mantenimiento: 1,
      tecnico: {
        codigo_usuario: "$tecnico.codigo_usuario",
        nombres: "$tecnico.nombres",
        apellidos: "$tecnico.apellidos"
      },
      equipo: {
        codigo_patrimonial: "$equipo.codigo_patrimonial",
        tipo_equipo: "$equipo.tipo_equipo",
        estado_actual: "$equipo.estado_actual"
      },
      reporte: {
        descripcion_falla: "$reporte.descripcion_falla",
        prioridad: "$reporte.prioridad",
        estado_reporte: "$reporte.estado_reporte"
      }
    }
  }
])

//=============================================================
// Consulta 9: Consultar historial de eventos de los equipos
//=============================================================
db.historial_equipos.aggregate([
  {
    $project: {
      _id: 0,
      datos_equipo: 1,
      tipo_evento: 1,
      descripcion_evento: 1,
      estado_anterior: 1,
      estado_nuevo: 1,
      fecha_evento: {
        $dateToString: {
          format: "%d/%m/%Y %H:%M",
          date: "$fecha_hora_evento",
          timezone: "America/Lima"
        }
      }
    }
  },
  {
    $sort: {
      fecha_hora_evento: 1
    }
  }
])

//=============================================================
// Consulta 10: Obtener cantidad de eventos por tipo en el historial
//=============================================================
db.historial_equipos.aggregate([
  {
    $group: {
      _id: "$tipo_evento",
      total_eventos: { $sum: 1 }
    }
  },
  {
    $sort: {
      total_eventos: -1
    }
  }
])