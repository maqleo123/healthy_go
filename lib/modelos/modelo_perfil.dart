class ModeloPerfil {
  String nombre;
  String apellido;
  int edad;
  double peso;
  double estatura;
  String genero;
  String objetivo;

  ModeloPerfil({
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.peso,
    required this.estatura,
    required this.genero,
    required this.objetivo,
  });

  // Convierte el perfil a un mapa para guardarlo en local
  Map<String, dynamic> aMapa() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'edad': edad,
      'peso': peso,
      'estatura': estatura,
      'genero': genero,
      'objetivo': objetivo,
    };
  }

  // Crea un perfil desde un mapa guardado en local
  factory ModeloPerfil.desdeMapa(Map<String, dynamic> mapa) {
    return ModeloPerfil(
      nombre: mapa['nombre'] ?? '',
      apellido: mapa['apellido'] ?? '',
      edad: mapa['edad'] ?? 0,
      peso: mapa['peso'] ?? 0.0,
      estatura: mapa['estatura'] ?? 0.0,
      genero: mapa['genero'] ?? '',
      objetivo: mapa['objetivo'] ?? '',
    );
  }
}
