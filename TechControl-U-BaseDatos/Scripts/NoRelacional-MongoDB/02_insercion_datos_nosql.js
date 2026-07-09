//=============================================================
// Selección de la base de datos "unitrack_nosql"
//=============================================================
use unitrack_nosql
//=============================================================
// Función para convertir fecha y hora a formato ISO 8601 con zona horaria de Lima
//=============================================================
function fechaLima(fecha, hora) {
  return new Date(fecha + "T" + hora + ":00-05:00")
}

//=============================================================
// Inserción de datos en la colección "usuarios"
//=============================================================
const usuarios = [
  {
    _id: ObjectId(),
    codigo_usuario: "U2024001",
    nombres: "Ángel",
    apellidos: "Cárdenas",
    correo_usuario: "angel.cardenas@universidad.edu.pe",
    telefono_usuario: "+51 987654321",
    rol: "Estudiante",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-01", "08:10")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024002",
    nombres: "María",
    apellidos: "Torres",
    correo_usuario: "maria.torres@universidad.edu.pe",
    telefono_usuario: "+51 912345678",
    rol: "Estudiante",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-02", "08:35")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024003",
    nombres: "Luis",
    apellidos: "Ramírez",
    correo_usuario: "luis.ramirez@universidad.edu.pe",
    telefono_usuario: "+51 923456789",
    rol: "Estudiante",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-03", "09:05")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024004",
    nombres: "Lucía",
    apellidos: "Fernández",
    correo_usuario: "lucia.fernandez@universidad.edu.pe",
    telefono_usuario: "+51 934567890",
    rol: "Estudiante",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-04", "09:40")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024005",
    nombres: "Carlos",
    apellidos: "Medina",
    correo_usuario: "carlos.medina@universidad.edu.pe",
    telefono_usuario: "+51 945678901",
    rol: "Estudiante",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-05", "10:15")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024006",
    nombres: "Sofía",
    apellidos: "Castro",
    correo_usuario: "sofia.castro@universidad.edu.pe",
    telefono_usuario: "+51 956789012",
    rol: "Docente",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-06", "10:50")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024007",
    nombres: "Roberto",
    apellidos: "Gómez",
    correo_usuario: "roberto.gomez@universidad.edu.pe",
    telefono_usuario: "+51 967890123",
    rol: "Docente",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-07", "11:20")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024008",
    nombres: "Gabriela",
    apellidos: "Torres",
    correo_usuario: "gabriela.torres@universidad.edu.pe",
    telefono_usuario: "+51 978901234",
    rol: "Docente",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-08", "11:55")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024009",
    nombres: "Andrés",
    apellidos: "Silva",
    correo_usuario: "andres.silva@universidad.edu.pe",
    telefono_usuario: "+51 989012345",
    rol: "Docente",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-09", "12:30")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024010",
    nombres: "Valeria",
    apellidos: "Rojas",
    correo_usuario: "valeria.rojas@universidad.edu.pe",
    telefono_usuario: "+51 990123456",
    rol: "Administrativo",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-10", "13:05")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024011",
    nombres: "Jorge",
    apellidos: "Paredes",
    correo_usuario: "jorge.paredes@universidad.edu.pe",
    telefono_usuario: "+51 901234567",
    rol: "Administrativo",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-11", "13:45")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024012",
    nombres: "Franco",
    apellidos: "Huamán",
    correo_usuario: "franco.huaman@universidad.edu.pe",
    telefono_usuario: "+51 912789456",
    rol: "Tecnico",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-12", "14:20")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024013",
    nombres: "Diana",
    apellidos: "Salazar",
    correo_usuario: "diana.salazar@universidad.edu.pe",
    telefono_usuario: "+51 913456789",
    rol: "Tecnico",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-13", "15:00")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024014",
    nombres: "Miguel",
    apellidos: "Lozano",
    correo_usuario: "miguel.lozano@universidad.edu.pe",
    telefono_usuario: "+51 914567890",
    rol: "Tecnico",
    estado_usuario: "Activo",
    fecha_registro: fechaLima("2026-04-14", "15:35")
  },
  {
    _id: ObjectId(),
    codigo_usuario: "U2024015",
    nombres: "Camila",
    apellidos: "Vargas",
    correo_usuario: "camila.vargas@universidad.edu.pe",
    telefono_usuario: "+51 915678901",
    rol: "Estudiante",
    estado_usuario: "Inactivo",
    fecha_registro: fechaLima("2026-04-15", "16:10")
  }
]

db.usuarios.insertMany(usuarios)

//=============================================================
// Inserción de datos en la colección "equipos"
//=============================================================
const equipos = [
  {
    _id: ObjectId(),
    codigo_patrimonial: "EQ-0001",
    tipo_equipo: "Computadora",
    marca: "Lenovo",
    modelo: "ThinkCentre M70q",
    numero_serie: "SN-LEN-0001",
    estado_actual: "Disponible",
    ubicacion: {
      nombre_ubicacion: "Laboratorio 301",
      tipo_ubicacion: "Laboratorio",
      descripcion: "Laboratorio de programación"
    },
    software_instalado: [
      { nombre_software: "Visual Studio Code", version: "1.90" },
      { nombre_software: "SQL Server Management Studio", version: "20" }
    ],
    accesorios: [
      { nombre_accesorio: "Teclado", estado_accesorio: "Operativo" },
      { nombre_accesorio: "Mouse", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Registro",
        descripcion_evento: "Equipo EQ-0001 registrado en el inventario institucional.",
        fecha_hora_evento: fechaLima("2026-04-01", "08:15")
      }
    ],
    fecha_registro: fechaLima("2026-04-01", "08:10")
  },
  {
    _id: ObjectId(),
    codigo_patrimonial: "EQ-0002",
    tipo_equipo: "Laptop",
    marca: "HP",
    modelo: "ProBook 440",
    numero_serie: "SN-HP-0002",
    estado_actual: "Prestado",
    ubicacion: {
      nombre_ubicacion: "Biblioteca Central",
      tipo_ubicacion: "Biblioteca",
      descripcion: "Área de préstamo de laptops"
    },
    software_instalado: [
      { nombre_software: "Microsoft Office", version: "2021" }
    ],
    accesorios: [
      { nombre_accesorio: "Cargador", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Préstamo",
        descripcion_evento: "Equipo EQ-0002 prestado a usuario interno.",
        fecha_hora_evento: fechaLima("2026-04-02", "09:20")
      }
    ],
    fecha_registro: fechaLima("2026-04-02", "08:35")
  },
  {
    _id: ObjectId(),
    codigo_patrimonial: "EQ-0003",
    tipo_equipo: "iPad",
    marca: "Apple",
    modelo: "iPad 10th Gen",
    numero_serie: "SN-APP-0003",
    estado_actual: "Disponible",
    ubicacion: {
      nombre_ubicacion: "Biblioteca Central",
      tipo_ubicacion: "Biblioteca",
      descripcion: "Módulo de préstamo de tablets"
    },
    software_instalado: [
      { nombre_software: "Safari", version: "17" },
      { nombre_software: "Notability", version: "14" }
    ],
    accesorios: [
      { nombre_accesorio: "Funda", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Registro",
        descripcion_evento: "Equipo EQ-0003 registrado para préstamo de iPads.",
        fecha_hora_evento: fechaLima("2026-04-03", "09:10")
      }
    ],
    fecha_registro: fechaLima("2026-04-03", "09:05")
  },
  {
    _id: ObjectId(),
    codigo_patrimonial: "EQ-0004",
    tipo_equipo: "Proyector",
    marca: "Epson",
    modelo: "PowerLite X49",
    numero_serie: "SN-EPS-0004",
    estado_actual: "Reservado",
    ubicacion: {
      nombre_ubicacion: "Aula A-204",
      tipo_ubicacion: "Aula",
      descripcion: "Aula de clases teóricas"
    },
    software_instalado: [],
    accesorios: [
      { nombre_accesorio: "Cable HDMI", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Reserva",
        descripcion_evento: "Equipo EQ-0004 reservado para clase.",
        fecha_hora_evento: fechaLima("2026-04-04", "10:05")
      }
    ],
    fecha_registro: fechaLima("2026-04-04", "09:40")
  },
  {
    _id: ObjectId(),
    codigo_patrimonial: "EQ-0005",
    tipo_equipo: "Impresora",
    marca: "Canon",
    modelo: "ImageCLASS",
    numero_serie: "SN-CAN-0005",
    estado_actual: "En mantenimiento",
    ubicacion: {
      nombre_ubicacion: "Soporte Técnico",
      tipo_ubicacion: "Soporte tecnico",
      descripcion: "Área de revisión técnica"
    },
    software_instalado: [],
    accesorios: [
      { nombre_accesorio: "Cable USB", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Mantenimiento",
        descripcion_evento: "Equipo EQ-0005 enviado a revisión técnica.",
        fecha_hora_evento: fechaLima("2026-04-05", "11:30")
      }
    ],
    fecha_registro: fechaLima("2026-04-05", "10:15")
  }
]

const tiposEquipo = ["Computadora", "Laptop", "Proyector", "Router", "Computadora", "Laptop", "iPad", "Proyector", "Computadora", "Laptop"]
const marcas = ["Dell", "Lenovo", "Epson", "Cisco", "HP", "Asus", "Apple", "BenQ", "Acer", "Dell"]
const modelos = ["OptiPlex 7090", "ThinkPad E14", "PowerLite W49", "RV340", "EliteDesk 800", "Vivobook 15", "iPad Air", "MS550", "Veriton X", "Latitude 5420"]
const estados = ["Disponible", "Disponible", "Fuera de servicio", "Disponible", "En mantenimiento", "Disponible", "Reservado", "Disponible", "Prestado", "Disponible"]
const horasEquipos = ["10:50", "11:20", "11:55", "12:30", "13:05", "13:45", "14:20", "15:00", "15:35", "16:10"]

for (let i = 6; i <= 15; i++) {
  let index = i - 6
  let codigo = "EQ-" + String(i).padStart(4, "0")
  let fecha = "2026-04-" + String(i).padStart(2, "0")

  equipos.push({
    _id: ObjectId(),
    codigo_patrimonial: codigo,
    tipo_equipo: tiposEquipo[index],
    marca: marcas[index],
    modelo: modelos[index],
    numero_serie: "SN-GEN-" + String(i).padStart(4, "0"),
    estado_actual: estados[index],
    ubicacion: {
      nombre_ubicacion: i % 2 === 0 ? "Laboratorio 302" : "Aula B-" + i,
      tipo_ubicacion: i % 2 === 0 ? "Laboratorio" : "Aula",
      descripcion: "Ambiente académico asignado"
    },
    software_instalado: [
      { nombre_software: "Google Chrome", version: "125" },
      { nombre_software: "Microsoft Office", version: "2021" }
    ],
    accesorios: [
      { nombre_accesorio: "Cable de poder", estado_accesorio: "Operativo" }
    ],
    historial_reciente: [
      {
        tipo_evento: "Registro",
        descripcion_evento: "Equipo " + codigo + " incorporado al inventario institucional.",
        fecha_hora_evento: fechaLima(fecha, horasEquipos[index])
      }
    ],
    fecha_registro: fechaLima(fecha, horasEquipos[index])
  })
}

db.equipos.insertMany(equipos)

//=============================================================
// Inserción de datos en la colección "prestamos"
//=============================================================
const prestamos = []

const horasPrestamo = [
  "08:15", "08:50", "09:25", "10:10", "10:45",
  "11:30", "12:05", "12:40", "13:20", "14:00",
  "14:35", "15:10", "15:45", "16:20", "16:55"
]

const estadosPrestamo = [
  "Devuelto", "Activo", "Retrasado", "Cancelado", "Devuelto",
  "Activo", "Devuelto", "Retrasado", "Activo", "Devuelto",
  "Cancelado", "Activo", "Devuelto", "Retrasado", "Activo"
]

for (let i = 0; i < 15; i++) {
  let usuario = usuarios[i]
  let equipo = equipos[i]
  let dia = String(i + 1).padStart(2, "0")

  let prestamo = {
    _id: ObjectId(),
    usuario_id: usuario._id,
    equipo_id: equipo._id,
    datos_usuario: {
      codigo_usuario: usuario.codigo_usuario,
      nombres: usuario.nombres,
      apellidos: usuario.apellidos
    },
    datos_equipo: {
      codigo_patrimonial: equipo.codigo_patrimonial,
      tipo_equipo: equipo.tipo_equipo
    },
    fecha_hora_prestamo: fechaLima("2026-05-" + dia, horasPrestamo[i]),
    fecha_hora_devolucion_estimada: fechaLima("2026-05-" + dia, "18:00"),
    estado_prestamo: estadosPrestamo[i],
    observaciones: "Préstamo registrado para uso académico del equipo tecnológico."
  }

  if (estadosPrestamo[i] === "Devuelto") {
    prestamo.fecha_hora_devolucion_real = fechaLima("2026-05-" + dia, "17:30")
    prestamo.estado_devolucion = "Equipo devuelto en buen estado"
  }

  prestamos.push(prestamo)
}

db.prestamos.insertMany(prestamos)

//=============================================================
// Inserción de datos en la colección "reservas"
//=============================================================
const reservas = []

const horasInicio = [
  "07:30", "08:00", "08:45", "09:15", "10:00",
  "10:30", "11:15", "12:00", "13:00", "13:45",
  "14:30", "15:15", "16:00", "16:45", "17:30"
]

const horasFin = [
  "09:00", "09:30", "10:15", "10:45", "11:30",
  "12:00", "12:45", "13:30", "14:30", "15:15",
  "16:00", "16:45", "17:30", "18:15", "19:00"
]

const estadosReserva = [
  "Activa", "Finalizada", "Cancelada", "Vencida", "Activa",
  "Finalizada", "Activa", "Cancelada", "Finalizada", "Vencida",
  "Activa", "Finalizada", "Cancelada", "Activa", "Finalizada"
]

for (let i = 0; i < 15; i++) {
  let usuario = usuarios[(i + 3) % usuarios.length]
  let equipo = equipos[(i + 2) % equipos.length]
  let dia = String(10 + i).padStart(2, "0")

  reservas.push({
    _id: ObjectId(),
    usuario_id: usuario._id,
    equipo_id: equipo._id,
    datos_usuario: {
      codigo_usuario: usuario.codigo_usuario,
      nombres: usuario.nombres,
      apellidos: usuario.apellidos
    },
    datos_equipo: {
      codigo_patrimonial: equipo.codigo_patrimonial,
      tipo_equipo: equipo.tipo_equipo
    },
    fecha_hora_inicio: fechaLima("2026-05-" + dia, horasInicio[i]),
    fecha_hora_fin: fechaLima("2026-05-" + dia, horasFin[i]),
    estado_reserva: estadosReserva[i],
    motivo_reserva: "Reserva de equipo para actividad académica programada."
  })
}

db.reservas.insertMany(reservas)

//=============================================================
// Inserción de datos en la colección "reportes_falla"
//=============================================================
const reportes = []

const fallas = [
  "El equipo no enciende correctamente.",
  "El teclado presenta fallas en algunas teclas.",
  "El equipo funciona lento durante el uso académico.",
  "El proyector no muestra imagen.",
  "El equipo no reconoce conexión a internet.",
  "La pantalla presenta parpadeos constantes.",
  "El mouse no responde correctamente.",
  "El sistema operativo demora en iniciar.",
  "El cargador presenta falso contacto.",
  "El equipo se apaga inesperadamente.",
  "No se encuentra instalado el software requerido.",
  "El audio del equipo no funciona.",
  "El puerto HDMI no responde.",
  "El equipo presenta sobrecalentamiento.",
  "La impresora no reconoce papel."
]

const horasReporte = [
  "08:05", "08:40", "09:10", "09:55", "10:25",
  "11:05", "11:45", "12:20", "13:10", "13:55",
  "14:25", "15:05", "15:50", "16:30", "17:05"
]

const estadosReporte = [
  "Pendiente", "En revisión", "Atendido", "Cerrado", "Pendiente",
  "En revisión", "Atendido", "Cerrado", "Pendiente", "En revisión",
  "Atendido", "Cerrado", "Pendiente", "En revisión", "Atendido"
]

const prioridades = [
  "Alta", "Media", "Baja", "Alta", "Media",
  "Baja", "Alta", "Media", "Baja", "Alta",
  "Media", "Baja", "Alta", "Media", "Baja"
]

for (let i = 0; i < 15; i++) {
  let usuario = usuarios[i]
  let equipo = equipos[i]
  let dia = String(i + 1).padStart(2, "0")

  reportes.push({
    _id: ObjectId(),
    equipo_id: equipo._id,
    usuario_reporta_id: usuario._id,
    datos_equipo: {
      codigo_patrimonial: equipo.codigo_patrimonial,
      tipo_equipo: equipo.tipo_equipo
    },
    datos_usuario_reporta: {
      codigo_usuario: usuario.codigo_usuario,
      nombres: usuario.nombres
    },
    descripcion_falla: fallas[i],
    fecha_hora_reporte: fechaLima("2026-06-" + dia, horasReporte[i]),
    estado_reporte: estadosReporte[i],
    prioridad: prioridades[i],
    ubicacion_reporte: {
      nombre_ubicacion: equipo.ubicacion.nombre_ubicacion,
      tipo_ubicacion: equipo.ubicacion.tipo_ubicacion
    },
    observaciones: "Reporte registrado durante la carga inicial de datos."
  })
}

db.reportes_falla.insertMany(reportes)

//=============================================================
// Inserción de datos en la colección "mantenimientos"
//=============================================================
const mantenimientos = []
const tecnicos = usuarios.filter(usuario => usuario.rol === "Tecnico")

const horasMantenimiento = [
  "08:30", "09:00", "09:45", "10:20", "11:00",
  "11:40", "12:15", "13:00", "13:35", "14:10",
  "14:50", "15:25", "16:05", "16:40", "17:15"
]

const resultados = [
  "Equipo reparado correctamente.",
  "Equipo requiere seguimiento adicional.",
  "Equipo operativo después de limpieza y revisión.",
  "Se reemplazó accesorio defectuoso.",
  "Se actualizó software requerido.",
  "Se verificó funcionamiento general del equipo.",
  "Se corrigió problema de conexión.",
  "Se realizó mantenimiento preventivo completo.",
  "Se derivó equipo a revisión avanzada.",
  "Se restauró configuración del sistema.",
  "Se validó funcionamiento de periféricos.",
  "Se limpió internamente el equipo.",
  "Se corrigió error de inicio.",
  "Se revisó cableado y conexiones.",
  "Equipo quedó fuera de servicio temporalmente."
]

const estadosMantenimiento = [
  "Finalizado", "En proceso", "Programado", "Finalizado", "Cancelado",
  "Finalizado", "En proceso", "Programado", "Finalizado", "Finalizado",
  "En proceso", "Programado", "Finalizado", "Cancelado", "Finalizado"
]

for (let i = 0; i < 15; i++) {
  let tecnico = tecnicos[i % tecnicos.length]
  let equipo = equipos[i]
  let reporte = reportes[i]
  let dia = String(5 + i).padStart(2, "0")

  mantenimientos.push({
    _id: ObjectId(),
    equipo_id: equipo._id,
    reporte_falla_id: reporte._id,
    tecnico_id: tecnico._id,
    datos_equipo: {
      codigo_patrimonial: equipo.codigo_patrimonial,
      tipo_equipo: equipo.tipo_equipo
    },
    datos_tecnico: {
      codigo_usuario: tecnico.codigo_usuario,
      nombres: tecnico.nombres,
      apellidos: tecnico.apellidos,
      especialidad: i % 2 === 0 ? "Soporte de hardware" : "Soporte de software"
    },
    fecha_hora_mantenimiento: fechaLima("2026-06-" + dia, horasMantenimiento[i]),
    tipo_mantenimiento: i % 2 === 0 ? "Correctivo" : "Preventivo",
    descripcion_mantenimiento: "Revisión técnica del equipo y validación de funcionamiento.",
    resultado_mantenimiento: resultados[i],
    estado_mantenimiento: estadosMantenimiento[i]
  })
}

db.mantenimientos.insertMany(mantenimientos)

//=============================================================
// Inserción de datos en la colección "historial_equipos"
//=============================================================
const historial = []

const tiposEvento = [
  "Préstamo", "Reserva", "Falla", "Mantenimiento", "Cambio de estado",
  "Préstamo", "Reserva", "Falla", "Mantenimiento", "Cambio de estado",
  "Préstamo", "Reserva", "Falla", "Mantenimiento", "Cambio de estado"
]

const horasHistorial = [
  "07:50", "08:25", "09:05", "09:35", "10:10",
  "10:55", "11:30", "12:10", "12:45", "13:25",
  "14:05", "14:45", "15:20", "16:00", "16:40"
]

for (let i = 0; i < 15; i++) {
  let equipo = equipos[i]
  let usuario = usuarios[i]
  let tipoEvento = tiposEvento[i]
  let dia = String(i + 1).padStart(2, "0")

  let referenciaEvento = prestamos[i]._id

  if (tipoEvento === "Reserva") {
    referenciaEvento = reservas[i]._id
  }

  if (tipoEvento === "Falla") {
    referenciaEvento = reportes[i]._id
  }

  if (tipoEvento === "Mantenimiento") {
    referenciaEvento = mantenimientos[i]._id
  }

  historial.push({
    _id: ObjectId(),
    equipo_id: equipo._id,
    datos_equipo: {
      codigo_patrimonial: equipo.codigo_patrimonial,
      tipo_equipo: equipo.tipo_equipo
    },
    tipo_evento: tipoEvento,
    descripcion_evento: "Evento de " + tipoEvento + " registrado para la trazabilidad del equipo tecnológico.",
    fecha_hora_evento: fechaLima("2026-07-" + dia, horasHistorial[i]),
    usuario_relacionado_id: usuario._id,
    referencia_evento_id: referenciaEvento,
    estado_anterior: i % 2 === 0 ? "Disponible" : "Prestado",
    estado_nuevo: i % 2 === 0 ? "Prestado" : "Disponible"
  })
}

db.historial_equipos.insertMany(historial)