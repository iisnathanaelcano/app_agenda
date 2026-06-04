class Tarea {
  int? id;
  final String nombre;
  final DateTime fecha;
  bool completada;
  final String materia;
  final String prioridad;
  final String tipoTarea;
  final int colorEstrella;

  Tarea({
    this.id,
    required this.nombre,
    required this.fecha,
    this.completada = false,
    required this.materia,
    required this.prioridad,
    required this.tipoTarea,
    required this.colorEstrella,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'fecha': fecha.toIso8601String(),
      'completada': completada ? 1 : 0,
      'materia': materia,
      'prioridad': prioridad,
      'tipo_tarea': tipoTarea,
      'color_estrella': colorEstrella,
    };
  }

  factory Tarea.fromMap(Map<String, dynamic> map) {
    return Tarea(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      fecha: DateTime.parse(map['fecha'] as String),
      completada: map['completada'] == 1,
      materia: map['materia'] as String? ?? 'General',
      prioridad: map['prioridad'] as String? ?? 'Media',
      tipoTarea: map['tipo_tarea'] as String? ?? 'Tarea',
      colorEstrella: map['color_estrella'] as int? ?? 0xFF2196F3,
    );
  }
}