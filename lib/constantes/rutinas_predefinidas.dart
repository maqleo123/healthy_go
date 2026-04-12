class EjercicioRutina {
  final String nombre;
  final String instruccion;
  final int seriesORepeticiones;
  final String unidad;

  const EjercicioRutina({
    required this.nombre,
    required this.instruccion,
    required this.seriesORepeticiones,
    required this.unidad,
  });
}

class RutinaPredefinida {
  final String id;
  final String nombre;
  final String descripcion;
  final String tipo;
  final String nivel;
  final List<EjercicioRutina> ejercicios;

  const RutinaPredefinida({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.tipo,
    required this.nivel,
    required this.ejercicios,
  });
}

const List<RutinaPredefinida> rutinasPredefinidas = [
  // CARDIO
  RutinaPredefinida(
    id: 'cardio_01',
    nombre: 'Caminata activa',
    descripcion: 'Rutina de caminata de intensidad moderada',
    tipo: 'Cardio',
    nivel: 'Basico',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Calentamiento',
        instruccion:
            'Camina a paso lento para calentar los musculos. Mantén la espalda recta y los brazos relajados.',
        seriesORepeticiones: 3,
        unidad: 'minutos',
      ),
      EjercicioRutina(
        nombre: 'Caminata a paso rapido',
        instruccion:
            'Aumenta el ritmo. Debes sentir que te cuesta hablar pero puedes hacerlo. Mueve los brazos con energia.',
        seriesORepeticiones: 10,
        unidad: 'minutos',
      ),
      EjercicioRutina(
        nombre: 'Trote suave',
        instruccion:
            'Alterna entre caminar rapido y trotar suave cada 30 segundos. Aterriza con el talon primero.',
        seriesORepeticiones: 5,
        unidad: 'minutos',
      ),
      EjercicioRutina(
        nombre: 'Enfriamiento',
        instruccion:
            'Reduce el ritmo gradualmente. Respira profundo y deja que tu frecuencia cardiaca baje.',
        seriesORepeticiones: 2,
        unidad: 'minutos',
      ),
    ],
  ),

  RutinaPredefinida(
    id: 'cardio_02',
    nombre: 'Cardio en casa',
    descripcion: 'Rutina de cardio sin equipamiento',
    tipo: 'Cardio',
    nivel: 'Intermedio',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Saltos de tijera',
        instruccion:
            'Pies juntos, salta abriendo piernas y brazos al mismo tiempo. Aterriza suave con las rodillas ligeramente dobladas.',
        seriesORepeticiones: 30,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Rodillas al pecho',
        instruccion:
            'Corre en su lugar levantando las rodillas hasta la altura de la cadera. Mantén el abdomen contraido.',
        seriesORepeticiones: 40,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Burpees',
        instruccion:
            'De pie, baja las manos al suelo, lanza los pies atras, haz una flexion, regresa y salta. Mantén el ritmo constante.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Mountain climbers',
        instruccion:
            'En posicion de plancha, lleva las rodillas al pecho alternando rapidamente. Mantén la cadera alineada.',
        seriesORepeticiones: 30,
        unidad: 'repeticiones',
      ),
    ],
  ),

  // FUERZA
  RutinaPredefinida(
    id: 'fuerza_01',
    nombre: 'Fuerza basica',
    descripcion: 'Rutina de fuerza con peso corporal',
    tipo: 'Fuerza',
    nivel: 'Basico',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Sentadillas',
        instruccion:
            'Pies al ancho de los hombros, baja como si fueras a sentarte. Rodillas no deben pasar los pies. Espalda recta.',
        seriesORepeticiones: 15,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Flexiones',
        instruccion:
            'Manos al ancho de los hombros, baja el pecho al suelo manteniendo el cuerpo recto. Si es dificil apoya las rodillas.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Zancadas',
        instruccion:
            'Da un paso largo hacia adelante y baja la rodilla trasera casi al suelo. Alterna piernas. Torso recto.',
        seriesORepeticiones: 12,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Plancha',
        instruccion:
            'Apoya antebrazos y pies. Cuerpo recto como una tabla. Abdomen contraido. No dejes caer la cadera.',
        seriesORepeticiones: 30,
        unidad: 'segundos',
      ),
    ],
  ),

  RutinaPredefinida(
    id: 'fuerza_02',
    nombre: 'Tren superior',
    descripcion: 'Enfocada en brazos, pecho y espalda',
    tipo: 'Fuerza',
    nivel: 'Intermedio',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Flexiones amplias',
        instruccion:
            'Manos mas separadas que los hombros. Baja lentamente contando 3 segundos. Sube rapido. Trabaja el pecho.',
        seriesORepeticiones: 12,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Flexiones diamante',
        instruccion:
            'Manos juntas formando un triangulo bajo el pecho. Codos pegados al cuerpo al bajar. Trabaja triceps.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Superman',
        instruccion:
            'Boca abajo, levanta brazos y piernas al mismo tiempo. Sostén 2 segundos arriba. Trabaja la espalda baja.',
        seriesORepeticiones: 12,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Plancha lateral',
        instruccion:
            'Apoya un antebrazo y el lado del pie. Cuerpo recto. Cadera arriba. Sostén el tiempo indicado cada lado.',
        seriesORepeticiones: 20,
        unidad: 'segundos',
      ),
    ],
  ),

  // FLEXIBILIDAD
  RutinaPredefinida(
    id: 'flex_01',
    nombre: 'Estiramientos matutinos',
    descripcion: 'Rutina suave para empezar el dia',
    tipo: 'Flexibilidad',
    nivel: 'Basico',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Estiramiento de cuello',
        instruccion:
            'Inclina la cabeza hacia un lado llevando la oreja al hombro. Mantén sin forzar. Cambia de lado.',
        seriesORepeticiones: 30,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Estiramiento de espalda',
        instruccion:
            'De pie, entrelaza los dedos y estira los brazos al frente arqueando la espalda. Siente el estiramiento entre los omoplatos.',
        seriesORepeticiones: 30,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Estiramiento de caderas',
        instruccion:
            'Sentado en el suelo, cruza una pierna sobre la otra doblada. Presiona suavemente la rodilla hacia abajo.',
        seriesORepeticiones: 40,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Postura del nino',
        instruccion:
            'Arrodillado, sienta los gluteos sobre los talones y estira los brazos al frente en el suelo. Respira profundo.',
        seriesORepeticiones: 45,
        unidad: 'segundos',
      ),
    ],
  ),

  RutinaPredefinida(
    id: 'flex_02',
    nombre: 'Yoga basico',
    descripcion: 'Posturas fundamentales de yoga',
    tipo: 'Flexibilidad',
    nivel: 'Basico',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Postura del perro boca abajo',
        instruccion:
            'Manos y pies en el suelo formando una V invertida. Talones hacia el suelo. Cabeza entre los brazos. Respira.',
        seriesORepeticiones: 45,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Postura del guerrero',
        instruccion:
            'Pierna adelantada doblada a 90 grados. Pierna trasera estirada. Brazos extendidos. Mira al frente. Cambia de lado.',
        seriesORepeticiones: 30,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Postura del arbol',
        instruccion:
            'De pie, apoya el pie en el tobillo o muslo interno. Manos juntas al pecho o arriba. Encuentra un punto fijo.',
        seriesORepeticiones: 30,
        unidad: 'segundos',
      ),
      EjercicioRutina(
        nombre: 'Postura del cadaver',
        instruccion:
            'Tumbado boca arriba completamente relajado. Brazos a los lados. Ojos cerrados. Solo respira y siente el cuerpo.',
        seriesORepeticiones: 60,
        unidad: 'segundos',
      ),
    ],
  ),

  // DEPORTES
  RutinaPredefinida(
    id: 'deporte_01',
    nombre: 'Calentamiento deportivo',
    descripcion: 'Calentamiento general para cualquier deporte',
    tipo: 'Deportes',
    nivel: 'Basico',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Trote suave',
        instruccion:
            'Trota a ritmo suave para elevar la temperatura corporal. Respira de forma controlada por la nariz.',
        seriesORepeticiones: 3,
        unidad: 'minutos',
      ),
      EjercicioRutina(
        nombre: 'Rotacion de articulaciones',
        instruccion:
            'Rota tobillos, rodillas, caderas, hombros y cuello en circulos. 10 veces cada articulacion en cada direccion.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Desplazamientos laterales',
        instruccion:
            'Muevete de lado a lado con pasos rapidos. Mantén las rodillas flexionadas y el centro de gravedad bajo.',
        seriesORepeticiones: 20,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Saltos de activacion',
        instruccion:
            'Salta en el lugar con energia, coordinando el movimiento de brazos y piernas. Aterriza suave.',
        seriesORepeticiones: 20,
        unidad: 'repeticiones',
      ),
    ],
  ),

  RutinaPredefinida(
    id: 'deporte_02',
    nombre: 'Agilidad y coordinacion',
    descripcion: 'Mejora tu velocidad de reaccion y coordinacion',
    tipo: 'Deportes',
    nivel: 'Intermedio',
    ejercicios: [
      EjercicioRutina(
        nombre: 'Escalera de agilidad simulada',
        instruccion:
            'Imagina una escalera en el suelo. Pisa dentro y fuera de cada casilla lo mas rapido posible. Rodillas arriba.',
        seriesORepeticiones: 3,
        unidad: 'series',
      ),
      EjercicioRutina(
        nombre: 'Sprint corto',
        instruccion:
            'Corre a maxima velocidad durante 10 metros, frena controlado y regresa trotando. Explosividad en la salida.',
        seriesORepeticiones: 5,
        unidad: 'series',
      ),
      EjercicioRutina(
        nombre: 'Salto vertical',
        instruccion:
            'Dobla las rodillas, balancea los brazos y salta lo mas alto posible. Aterriza con las rodillas flexionadas.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
      EjercicioRutina(
        nombre: 'Cambios de direccion',
        instruccion:
            'Corre 3 pasos al frente, gira rapido y corre 3 pasos atras. Alterna izquierda y derecha. Maximo esfuerzo.',
        seriesORepeticiones: 10,
        unidad: 'repeticiones',
      ),
    ],
  ),
];
