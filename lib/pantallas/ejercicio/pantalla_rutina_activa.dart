import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../constantes/rutinas_predefinidas.dart';
import '../../modelos/modelo_ejercicio.dart';
import '../../servicios/servicio_ejercicio.dart';

class PantallaRutinaActiva extends StatefulWidget {
  final RutinaPredefinida rutina;

  const PantallaRutinaActiva({super.key, required this.rutina});

  @override
  State<PantallaRutinaActiva> createState() => _EstadoPantallaRutinaActiva();
}

class _EstadoPantallaRutinaActiva extends State<PantallaRutinaActiva> {
  int _indiceActual = 0;
  bool _corriendo = false;
  bool _terminado = false;
  int _segundosEjercicio = 0;
  int _segundosTotales = 0;
  Timer? _temporizador;

  @override
  void dispose() {
    _temporizador?.cancel();
    super.dispose();
  }

  void _iniciarCronometro() {
    _temporizador = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _segundosEjercicio++;
        _segundosTotales++;
      });
    });
    setState(() => _corriendo = true);
  }

  void _pausarCronometro() {
    _temporizador?.cancel();
    setState(() => _corriendo = false);
  }

  void _siguienteEjercicio() {
    _temporizador?.cancel();
    final esUltimo = _indiceActual == widget.rutina.ejercicios.length - 1;
    if (esUltimo) {
      setState(() {
        _corriendo = false;
        _terminado = true;
      });
      _guardarRegistro();
    } else {
      setState(() {
        _indiceActual++;
        _segundosEjercicio = 0;
        _corriendo = false;
      });
    }
  }

  String _formatearTiempo(int segundos) {
    final minutos = segundos ~/ 60;
    final segs = segundos % 60;
    return '${minutos.toString().padLeft(2, '0')}:${segs.toString().padLeft(2, '0')}';
  }

  Future<void> _guardarRegistro() async {
    final registro = ModeloEjercicio(
      id: const Uuid().v4(),
      fecha: DateTime.now(),
      nombreRutina: widget.rutina.nombre,
      duracionMinutos: (_segundosTotales / 60).ceil(),
      tipoEjercicio: widget.rutina.tipo,
      intensidad: widget.rutina.nivel == 'Basico' ? 'Baja' : 'Media',
      notas: 'Completada via panel de rutinas',
    );
    await Provider.of<ServicioEjercicio>(
      context,
      listen: false,
    ).agregarRegistro(registro);
  }

  @override
  Widget build(BuildContext context) {
    if (_terminado) return _pantallaFinal();
    final ejercicio = widget.rutina.ejercicios[_indiceActual];
    final total = widget.rutina.ejercicios.length;

    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: Text(widget.rutina.nombre, style: estiloTitulo),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => _confirmarSalida(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Progreso
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Ejercicio ${_indiceActual + 1} de $total',
                  style: estiloSuave,
                ),
                Text(
                  'Total: ${_formatearTiempo(_segundosTotales)}',
                  style: estiloSuave,
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (_indiceActual + 1) / total,
              backgroundColor: colorBorde,
              color: colorPrimario,
              minHeight: 6,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 32),

            // Nombre del ejercicio
            Text(
              ejercicio.nombre,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: colorTexto,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: colorVerdeSuave,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${ejercicio.seriesORepeticiones} ${ejercicio.unidad}',
                style: const TextStyle(
                  color: colorPrimario,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Instruccion
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorTarjeta,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorBorde),
              ),
              child: Text(
                ejercicio.instruccion,
                style: estiloCuerpo,
                textAlign: TextAlign.center,
              ),
            ),
            const Spacer(),

            // Cronometro
            Text(
              _formatearTiempo(_segundosEjercicio),
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: colorPrimario,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Tiempo en este ejercicio', style: estiloSuave),
            const SizedBox(height: 32),

            // Botones
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _corriendo
                        ? _pausarCronometro
                        : _iniciarCronometro,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorPrimario,
                      side: const BorderSide(color: colorPrimario),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      _corriendo ? 'Pausar' : 'Iniciar',
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _siguienteEjercicio,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorPrimario,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      _indiceActual == total - 1 ? 'Terminar' : 'Siguiente',
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _pantallaFinal() {
    return Scaffold(
      backgroundColor: colorFondo,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: colorPrimario, size: 80),
              const SizedBox(height: 24),
              const Text(
                'Rutina completada',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: colorTexto,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.rutina.nombre,
                style: estiloSuave,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colorVerdeSuave,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colorBorde),
                ),
                child: Column(
                  children: [
                    const Text('Tiempo total', style: estiloSuave),
                    const SizedBox(height: 8),
                    Text(
                      _formatearTiempo(_segundosTotales),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: colorPrimario,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${widget.rutina.ejercicios.length} ejercicios completados',
                      style: estiloSubtitulo,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorPrimario,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Volver al panel',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmarSalida(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Salir de la rutina'),
        content: const Text(
          'Si sales ahora no se guardara el progreso. Deseas salir?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Salir', style: TextStyle(color: colorError)),
          ),
        ],
      ),
    );
  }
}
