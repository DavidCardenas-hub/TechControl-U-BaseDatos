// Creación de la base de datos No Relacional MongoDB
use unitrack_nosql
// Creación de la colección "usuarios" con validación de esquema
db.createCollection("usuarios", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Usuarios",
      required: [
        "codigo_usuario",
        "nombres",
        "apellidos",
        "correo_usuario",
        "rol",
        "estado_usuario",
        "fecha_registro"
      ],
      properties: {
        codigo_usuario: {
          bsonType: "string",
          description: "Código institucional del usuario."
        },
        nombres: {
          bsonType: "string",
          description: "Nombres del usuario."
        },
        apellidos: {
          bsonType: "string",
          description: "Apellidos del usuario."
        },
        correo_usuario: {
          bsonType: "string",
          pattern: "^[\\w\\.-]+@[\\w\\.-]+\\.\\w+$",
          description: "Correo institucional del usuario."
        },
        telefono_usuario: {
          bsonType: "string",
          description: "Número de contacto del usuario."
        },
        rol: {
          bsonType: "string",
          enum: ["Estudiante", "Docente", "Administrativo", "Tecnico"],
          description: "Rol del usuario dentro del sistema."
        },
        estado_usuario: {
          bsonType: "string",
          enum: ["Activo", "Inactivo"],
          description: "Estado del usuario."
        },
        fecha_registro: {
          bsonType: "date",
          description: "Fecha de registro del usuario."
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//=============================================================
// Creación de la colección "equipos" con validación de esquema
//=============================================================
db.createCollection("equipos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Equipos",
      required: [
        "codigo_patrimonial",
        "tipo_equipo",
        "marca",
        "modelo",
        "numero_serie",
        "estado_actual",
        "ubicacion",
        "fecha_registro"
      ],
      properties: {
        codigo_patrimonial: {
          bsonType: "string"
        },
        tipo_equipo: {
          bsonType: "string",
          enum: ["Computadora", "Laptop", "iPad", "Proyector", "Impresora", "Router", "Otro"]
        },
        marca: {
          bsonType: "string"
        },
        modelo: {
          bsonType: "string"
        },
        numero_serie: {
          bsonType: "string"
        },
        estado_actual: {
          bsonType: "string",
          enum: ["Disponible", "Prestado", "Reservado", "En mantenimiento", "Fuera de servicio"]
        },
        ubicacion: {
          bsonType: "object",
          required: ["nombre_ubicacion", "tipo_ubicacion"],
          properties: {
            nombre_ubicacion: {
              bsonType: "string"
            },
            tipo_ubicacion: {
              bsonType: "string",
              enum: ["Biblioteca", "Aula", "Laboratorio", "Almacen", "Soporte tecnico"]
            },
            descripcion: {
              bsonType: "string"
            }
          }
        },
        software_instalado: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["nombre_software", "version"],
            properties: {
              nombre_software: {
                bsonType: "string"
              },
              version: {
                bsonType: "string"
              }
            }
          }
        },
        accesorios: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["nombre_accesorio", "estado_accesorio"],
            properties: {
              nombre_accesorio: {
                bsonType: "string"
              },
              estado_accesorio: {
                bsonType: "string",
                enum: ["Operativo", "Dañado", "Perdido", "En revisión"]
              }
            }
          }
        },
        historial_reciente: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["tipo_evento", "descripcion_evento", "fecha_hora_evento"],
            properties: {
              tipo_evento: {
                bsonType: "string"
              },
              descripcion_evento: {
                bsonType: "string"
              },
              fecha_hora_evento: {
                bsonType: "date"
              }
            }
          }
        },
        fecha_registro: {
          bsonType: "date"
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//===============================================================
// Creación de la colección "prestamos" con validación de esquema
//===============================================================
db.createCollection("prestamos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Préstamos",
      required: [
        "usuario_id",
        "equipo_id",
        "datos_usuario",
        "datos_equipo",
        "fecha_hora_prestamo",
        "fecha_hora_devolucion_estimada",
        "estado_prestamo"
      ],
      properties: {
        usuario_id: {
          bsonType: "objectId"
        },
        equipo_id: {
          bsonType: "objectId"
        },
        datos_usuario: {
          bsonType: "object",
          required: ["codigo_usuario", "nombres", "apellidos"],
          properties: {
            codigo_usuario: { bsonType: "string" },
            nombres: { bsonType: "string" },
            apellidos: { bsonType: "string" }
          }
        },
        datos_equipo: {
          bsonType: "object",
          required: ["codigo_patrimonial", "tipo_equipo"],
          properties: {
            codigo_patrimonial: { bsonType: "string" },
            tipo_equipo: { bsonType: "string" }
          }
        },
        fecha_hora_prestamo: {
          bsonType: "date"
        },
        fecha_hora_devolucion_estimada: {
          bsonType: "date"
        },
        fecha_hora_devolucion_real: {
          bsonType: "date"
        },
        estado_prestamo: {
          bsonType: "string",
          enum: ["Activo", "Devuelto", "Retrasado", "Cancelado"]
        },
        estado_devolucion: {
          bsonType: "string"
        },
        observaciones: {
          bsonType: "string"
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//===============================================================
// Creación de la colección "reservas" con validación de esquema
//===============================================================
db.createCollection("reservas", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Reservas",
      required: [
        "usuario_id",
        "equipo_id",
        "datos_usuario",
        "datos_equipo",
        "fecha_hora_inicio",
        "fecha_hora_fin",
        "estado_reserva"
      ],
      properties: {
        usuario_id: {
          bsonType: "objectId"
        },
        equipo_id: {
          bsonType: "objectId"
        },
        datos_usuario: {
          bsonType: "object",
          required: ["codigo_usuario", "nombres", "apellidos"],
          properties: {
            codigo_usuario: { bsonType: "string" },
            nombres: { bsonType: "string" },
            apellidos: { bsonType: "string" }
          }
        },
        datos_equipo: {
          bsonType: "object",
          required: ["codigo_patrimonial", "tipo_equipo"],
          properties: {
            codigo_patrimonial: { bsonType: "string" },
            tipo_equipo: { bsonType: "string" }
          }
        },
        fecha_hora_inicio: {
          bsonType: "date"
        },
        fecha_hora_fin: {
          bsonType: "date"
        },
        estado_reserva: {
          bsonType: "string",
          enum: ["Activa", "Cancelada", "Finalizada", "Vencida"]
        },
        motivo_reserva: {
          bsonType: "string"
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//===============================================================
// Creación de la colección "reportes_falla" con validación de esquema
//===============================================================
db.createCollection("reportes_falla", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Reportes de Falla",
      required: [
        "equipo_id",
        "usuario_reporta_id",
        "datos_equipo",
        "datos_usuario_reporta",
        "descripcion_falla",
        "fecha_hora_reporte",
        "estado_reporte"
      ],
      properties: {
        equipo_id: {
          bsonType: "objectId"
        },
        usuario_reporta_id: {
          bsonType: "objectId"
        },
        datos_equipo: {
          bsonType: "object",
          required: ["codigo_patrimonial", "tipo_equipo"],
          properties: {
            codigo_patrimonial: { bsonType: "string" },
            tipo_equipo: { bsonType: "string" }
          }
        },
        datos_usuario_reporta: {
          bsonType: "object",
          required: ["codigo_usuario", "nombres"],
          properties: {
            codigo_usuario: { bsonType: "string" },
            nombres: { bsonType: "string" }
          }
        },
        descripcion_falla: {
          bsonType: "string"
        },
        fecha_hora_reporte: {
          bsonType: "date"
        },
        estado_reporte: {
          bsonType: "string",
          enum: ["Pendiente", "En revisión", "Atendido", "Cerrado"]
        },
        prioridad: {
          bsonType: "string",
          enum: ["Baja", "Media", "Alta"]
        },
        ubicacion_reporte: {
          bsonType: "object",
          properties: {
            nombre_ubicacion: { bsonType: "string" },
            tipo_ubicacion: { bsonType: "string" }
          }
        },
        observaciones: {
          bsonType: "string"
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//===============================================================
// Creación de la colección "mantenimientos" con validación de esquema
//===============================================================
db.createCollection("mantenimientos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Mantenimientos",
      required: [
        "equipo_id",
        "tecnico_id",
        "datos_equipo",
        "datos_tecnico",
        "fecha_hora_mantenimiento",
        "tipo_mantenimiento",
        "descripcion_mantenimiento",
        "resultado_mantenimiento",
        "estado_mantenimiento"
      ],
      properties: {
        equipo_id: {
          bsonType: "objectId"
        },
        reporte_falla_id: {
          bsonType: "objectId"
        },
        tecnico_id: {
          bsonType: "objectId"
        },
        datos_equipo: {
          bsonType: "object",
          required: ["codigo_patrimonial", "tipo_equipo"],
          properties: {
            codigo_patrimonial: { bsonType: "string" },
            tipo_equipo: { bsonType: "string" }
          }
        },
        datos_tecnico: {
          bsonType: "object",
          required: ["codigo_usuario", "nombres", "apellidos", "especialidad"],
          properties: {
            codigo_usuario: { bsonType: "string" },
            nombres: { bsonType: "string" },
            apellidos: { bsonType: "string" },
            especialidad: { bsonType: "string" }
          }
        },
        fecha_hora_mantenimiento: {
          bsonType: "date"
        },
        tipo_mantenimiento: {
          bsonType: "string",
          enum: ["Preventivo", "Correctivo"]
        },
        descripcion_mantenimiento: {
          bsonType: "string"
        },
        resultado_mantenimiento: {
          bsonType: "string"
        },
        estado_mantenimiento: {
          bsonType: "string",
          enum: ["Programado", "En proceso", "Finalizado", "Cancelado"]
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})
//===============================================================
// Creación de la colección "historial_equipos" con validación de esquema
//===============================================================
db.createCollection("historial_equipos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de Historial de Equipos",
      required: [
        "equipo_id",
        "datos_equipo",
        "tipo_evento",
        "descripcion_evento",
        "fecha_hora_evento"
      ],
      properties: {
        equipo_id: {
          bsonType: "objectId"
        },
        datos_equipo: {
          bsonType: "object",
          required: ["codigo_patrimonial", "tipo_equipo"],
          properties: {
            codigo_patrimonial: { bsonType: "string" },
            tipo_equipo: { bsonType: "string" }
          }
        },
        tipo_evento: {
          bsonType: "string",
          enum: ["Préstamo", "Reserva", "Falla", "Mantenimiento", "Cambio de estado"]
        },
        descripcion_evento: {
          bsonType: "string"
        },
        fecha_hora_evento: {
          bsonType: "date"
        },
        usuario_relacionado_id: {
          bsonType: "objectId"
        },
        referencia_evento_id: {
          bsonType: "objectId"
        },
        estado_anterior: {
          bsonType: "string"
        },
        estado_nuevo: {
          bsonType: "string"
        }
      }
    }
  },
  validationAction: "error",
  validationLevel: "strict"
})