class ModeloEjercicio {
  final String id;
  final DateTime fecha;
  final String nombreRutina;
  final int duracionMinutos;
  final String tipoEjercicio;
  final String intensidad;
  final String? notas;

  ModeloEjercicio({
    required this.id,
    required this.fecha,
    required this.nombreRutina,
    required this.duracionMinutos,
    required this.tipoEjercicio,
    required this.intensidad,
    this.notas,
  });

  Map<String, dynamic> aMapa() {
    return {
      'id': id,
      'fecha': fecha.toIso8601String(),
      'nombreRutina': nombreRutina,
      'duracionMinutos': duracionMinutos,
      'tipoEjercicio': tipoEjercicio,
      'intensidad': intensidad,
      'notas': notas,
    };
  }

  factory ModeloEjercicio.desdeMapa(Map<String, dynamic> mapa) {
    return ModeloEjercicio(
      id: mapa['id'],
      fecha: DateTime.parse(mapa['fecha']),
      nombreRutina: mapa['nombreRutina'],
      duracionMinutos: mapa['duracionMinutos'],
      tipoEjercicio: mapa['tipoEjercicio'],
      intensidad: mapa['intensidad'],
      notas: mapa['notas'],
    );
  }
}
