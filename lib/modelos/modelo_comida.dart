class ModeloComida {
  final String id;
  final DateTime fecha;
  final String tipoComida;
  final String nombreAlimento;
  final double calorias;
  final double proteinas;
  final double carbohidratos;
  final double grasas;
  final String? notas;

  ModeloComida({
    required this.id,
    required this.fecha,
    required this.tipoComida,
    required this.nombreAlimento,
    required this.calorias,
    required this.proteinas,
    required this.carbohidratos,
    required this.grasas,
    this.notas,
  });

  Map<String, dynamic> aMapa() {
    return {
      'id': id,
      'fecha': fecha.toIso8601String(),
      'tipoComida': tipoComida,
      'nombreAlimento': nombreAlimento,
      'calorias': calorias,
      'proteinas': proteinas,
      'carbohidratos': carbohidratos,
      'grasas': grasas,
      'notas': notas,
    };
  }

  factory ModeloComida.desdeMapa(Map<String, dynamic> mapa) {
    return ModeloComida(
      id: mapa['id'],
      fecha: DateTime.parse(mapa['fecha']),
      tipoComida: mapa['tipoComida'],
      nombreAlimento: mapa['nombreAlimento'],
      calorias: mapa['calorias'],
      proteinas: mapa['proteinas'],
      carbohidratos: mapa['carbohidratos'],
      grasas: mapa['grasas'],
      notas: mapa['notas'],
    );
  }
}
