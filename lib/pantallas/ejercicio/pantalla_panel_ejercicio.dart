import 'package:flutter/material.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../constantes/rutinas_predefinidas.dart';
import 'pantalla_rutina_activa.dart';

class PantallaEjercicio extends StatefulWidget {
  const PantallaEjercicio({super.key});

  @override
  State<PantallaEjercicio> createState() => _EstadoPantallaEjercicio();
}

class _EstadoPantallaEjercicio extends State<PantallaEjercicio>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _tipos = ['Cardio', 'Fuerza', 'Flexibilidad', 'Deportes'];

  final Map<String, IconData> _iconosTipo = {
    'Cardio': Icons.directions_run,
    'Fuerza': Icons.fitness_center,
    'Flexibilidad': Icons.self_improvement,
    'Deportes': Icons.sports,
  };

  final Map<String, Color> _coloresTipo = {
    'Cardio': Color(0xFFFF7043),
    'Fuerza': Color(0xFF4CAF50),
    'Flexibilidad': Color(0xFF26A69A),
    'Deportes': Color(0xFF5C6BC0),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tipos.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Ejercicio', style: estiloTitulo),
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorPrimario,
          unselectedLabelColor: colorTextoSuave,
          indicatorColor: colorPrimario,
          tabs: _tipos
              .map(
                (tipo) =>
                    Tab(icon: Icon(_iconosTipo[tipo], size: 20), text: tipo),
              )
              .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _tipos.map((tipo) => _vistaRutinas(tipo)).toList(),
      ),
    );
  }

  Widget _vistaRutinas(String tipo) {
    final rutinas = rutinasPredefinidas.where((r) => r.tipo == tipo).toList();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rutinas.length,
      itemBuilder: (context, indice) {
        return _tarjetaRutina(rutinas[indice]);
      },
    );
  }

  Widget _tarjetaRutina(RutinaPredefinida rutina) {
    final color = _coloresTipo[rutina.tipo] ?? colorPrimario;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(_iconosTipo[rutina.tipo], color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(rutina.nombre, style: estiloSubtitulo),
                      const SizedBox(height: 2),
                      Text(rutina.descripcion, style: estiloSuave),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    rutina.nivel,
                    style: TextStyle(
                      fontSize: 11,
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${rutina.ejercicios.length} ejercicios',
                  style: estiloSuave,
                ),
                const SizedBox(height: 12),
                ...rutina.ejercicios.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Icon(Icons.circle, size: 6, color: color),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${e.nombre} - ${e.seriesORepeticiones} ${e.unidad}',
                            style: estiloCuerpo,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PantallaRutinaActiva(rutina: rutina),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Iniciar rutina',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
