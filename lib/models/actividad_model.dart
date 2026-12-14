class Actividad {
  final String id;
  final String nombre;
  final DateTime fecha;
  final String observaciones;

  const Actividad({
    required this.id,
    required this.nombre,
    required this.fecha,
    required this.observaciones,
  });

  // Convertir una actividad en formato JSON para guardarla.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'fecha': fecha.toIso8601String(),
      'observaciones': observaciones,
    };
  }

  // Recuperar una actividad desde formato JSON.
  factory Actividad.fromJson(Map<String, dynamic> json) {
    return Actividad(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
      observaciones: json['observaciones'] as String? ?? '',
    );
  }
}