class ModeloSueno {
  final String id;
  final DateTime fecha;
  final DateTime horaDormir;
  final DateTime horaDespertar;
  final double horasDormidas;
  final String calidadSueno;
  final String? notas;

  ModeloSueno({
    required this.id,
    required this.fecha,
    required this.horaDormir,
    required this.horaDespertar,
    required this.horasDormidas,
    required this.calidadSueno,
    this.notas,
  });

  // Calcula las horas dormidas entre dos horas
  static double calcularHoras(DateTime dormir, DateTime despertar) {
    DateTime despertarFinal = despertar;
    // Si la hora de despertar es antes que la de dormir, es del dia siguiente
    if (despertar.isBefore(dormir)) {
      despertarFinal = despertar.add(const Duration(days: 1));
    }
    final diferencia = despertarFinal.difference(dormir);
    return diferencia.inMinutes / 60.0;
  }

  // Evalua la calidad segun las horas dormidas
  static String evaluarCalidad(double horas) {
    if (horas >= 7 && horas <= 9) return 'Muy buena';
    if (horas >= 6 && horas < 7) return 'Buena';
    if (horas >= 5 && horas < 6) return 'Regular';
    if (horas >= 9) return 'Buena';
    return 'Mala';
  }

  Map<String, dynamic> aMapa() {
    return {
      'id': id,
      'fecha': fecha.toIso8601String(),
      'horaDormir': horaDormir.toIso8601String(),
      'horaDespertar': horaDespertar.toIso8601String(),
      'horasDormidas': horasDormidas,
      'calidadSueno': calidadSueno,
      'notas': notas,
    };
  }

  factory ModeloSueno.desdeMapa(Map<String, dynamic> mapa) {
    return ModeloSueno(
      id: mapa['id'],
      fecha: DateTime.parse(mapa['fecha']),
      horaDormir: DateTime.parse(mapa['horaDormir']),
      horaDespertar: DateTime.parse(mapa['horaDespertar']),
      horasDormidas: mapa['horasDormidas'],
      calidadSueno: mapa['calidadSueno'],
      notas: mapa['notas'],
    );
  }
}
