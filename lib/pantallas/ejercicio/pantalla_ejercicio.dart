import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../modelos/modelo_ejercicio.dart';
import '../../servicios/servicio_ejercicio.dart';

class PantallaEjercicio extends StatefulWidget {
  const PantallaEjercicio({super.key});

  @override
  State<PantallaEjercicio> createState() => _EstadoPantallaEjercicio();
}

class _EstadoPantallaEjercicio extends State<PantallaEjercicio> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<ServicioEjercicio>(
        context,
        listen: false,
      ).cargarRegistros(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Rutinas de ejercicio', style: estiloTitulo),
      ),
      body: Consumer<ServicioEjercicio>(
        builder: (context, servicio, _) {
          return Column(
            children: [
              _tarjetasResumen(servicio),
              const SizedBox(height: 8),
              Expanded(
                child: servicio.registrosOrdenados.isEmpty
                    ? _vistaVacia()
                    : _listaRegistros(servicio),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarFormulario(context),
        backgroundColor: colorPrimario,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _tarjetasResumen(ServicioEjercicio servicio) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: _tarjetaStat(
              icono: Icons.timer_outlined,
              valor: '${servicio.minutosSemana} min',
              etiqueta: 'Esta semana',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _tarjetaStat(
              icono: Icons.fitness_center,
              valor: '${servicio.sesionesSemana} sesiones',
              etiqueta: 'Esta semana',
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaStat({
    required IconData icono,
    required String valor,
    required String etiqueta,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorVerdeSuave,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        children: [
          Icon(icono, color: colorPrimario, size: 28),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(valor, style: estiloSubtitulo),
              Text(etiqueta, style: estiloSuave),
            ],
          ),
        ],
      ),
    );
  }

  Widget _vistaVacia() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.fitness_center_outlined, size: 64, color: colorBorde),
          SizedBox(height: 16),
          Text('Sin rutinas registradas', style: estiloSuave),
          SizedBox(height: 8),
          Text('Toca el boton + para agregar una', style: estiloSuave),
        ],
      ),
    );
  }

  Widget _listaRegistros(ServicioEjercicio servicio) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: servicio.registrosOrdenados.length,
      itemBuilder: (context, indice) {
        final registro = servicio.registrosOrdenados[indice];
        return _tarjetaRegistro(registro, servicio);
      },
    );
  }

  Color _colorIntensidad(String intensidad) {
    switch (intensidad) {
      case 'Alta':
        return colorError;
      case 'Media':
        return colorSecundario;
      default:
        return colorPrimario;
    }
  }

  Widget _tarjetaRegistro(
    ModeloEjercicio registro,
    ServicioEjercicio servicio,
  ) {
    final formato = DateFormat('dd MMM yyyy', 'es');
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colorVerdeSuave,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _iconoTipo(registro.tipoEjercicio),
              color: colorPrimario,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(registro.nombreRutina, style: estiloSubtitulo),
                const SizedBox(height: 4),
                Text(
                  '${registro.tipoEjercicio} - ${registro.duracionMinutos} min',
                  style: estiloSuave,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(formato.format(registro.fecha), style: estiloSuave),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _colorIntensidad(
                          registro.intensidad,
                        ).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        registro.intensidad,
                        style: TextStyle(
                          fontSize: 12,
                          color: _colorIntensidad(registro.intensidad),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                if (registro.notas != null && registro.notas!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(registro.notas!, style: estiloSuave),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: colorError),
            onPressed: () => servicio.eliminarRegistro(registro.id),
          ),
        ],
      ),
    );
  }

  IconData _iconoTipo(String tipo) {
    switch (tipo) {
      case 'Cardio':
        return Icons.directions_run;
      case 'Fuerza':
        return Icons.fitness_center;
      case 'Flexibilidad':
        return Icons.self_improvement;
      case 'Deporte':
        return Icons.sports;
      default:
        return Icons.directions_walk;
    }
  }

  void _mostrarFormulario(BuildContext context) {
    final nombreControl = TextEditingController();
    final duracionControl = TextEditingController();
    final notasControl = TextEditingController();
    String tipoSeleccionado = 'Cardio';
    String intensidadSeleccionada = 'Media';
    DateTime fechaSeleccionada = DateTime.now();
    final formKey = GlobalKey<FormState>();

    final List<String> tipos = [
      'Cardio',
      'Fuerza',
      'Flexibilidad',
      'Deporte',
      'Otro',
    ];

    final List<String> intensidades = ['Baja', 'Media', 'Alta'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: colorFondo,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (contextoHoja) {
        return StatefulBuilder(
          builder: (contextoHoja, actualizarHoja) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(contextoHoja).viewInsets.bottom + 24,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Nueva rutina', style: estiloSubtitulo),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () async {
                        final seleccion = await showDatePicker(
                          context: contextoHoja,
                          initialDate: fechaSeleccionada,
                          firstDate: DateTime(2024),
                          lastDate: DateTime.now(),
                        );
                        if (seleccion != null) {
                          actualizarHoja(() => fechaSeleccionada = seleccion);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: colorBorde),
                          borderRadius: BorderRadius.circular(8),
                          color: colorTarjeta,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 18,
                              color: colorTextoSuave,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              DateFormat(
                                'dd MMM yyyy',
                                'es',
                              ).format(fechaSeleccionada),
                              style: estiloCuerpo,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: nombreControl,
                      decoration: decoracionCampo(
                        'Nombre de la rutina',
                        pista: 'Ejemplo: Carrera matutina',
                      ),
                      validator: (valor) => valor == null || valor.isEmpty
                          ? 'Ingresa el nombre de la rutina'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: duracionControl,
                      decoration: decoracionCampo('Duracion', pista: 'Minutos'),
                      keyboardType: TextInputType.number,
                      validator: (valor) => valor == null || valor.isEmpty
                          ? 'Ingresa la duracion'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: tipoSeleccionado,
                      decoration: decoracionCampo('Tipo de ejercicio'),
                      items: tipos
                          .map(
                            (t) => DropdownMenuItem(value: t, child: Text(t)),
                          )
                          .toList(),
                      onChanged: (valor) =>
                          actualizarHoja(() => tipoSeleccionado = valor!),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: intensidadSeleccionada,
                      decoration: decoracionCampo('Intensidad'),
                      items: intensidades
                          .map(
                            (i) => DropdownMenuItem(value: i, child: Text(i)),
                          )
                          .toList(),
                      onChanged: (valor) =>
                          actualizarHoja(() => intensidadSeleccionada = valor!),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: notasControl,
                      decoration: decoracionCampo('Notas', pista: 'Opcional'),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (!formKey.currentState!.validate()) return;
                          final nuevoRegistro = ModeloEjercicio(
                            id: const Uuid().v4(),
                            fecha: fechaSeleccionada,
                            nombreRutina: nombreControl.text.trim(),
                            duracionMinutos: int.parse(
                              duracionControl.text.trim(),
                            ),
                            tipoEjercicio: tipoSeleccionado,
                            intensidad: intensidadSeleccionada,
                            notas: notasControl.text.trim().isEmpty
                                ? null
                                : notasControl.text.trim(),
                          );
                          Provider.of<ServicioEjercicio>(
                            context,
                            listen: false,
                          ).agregarRegistro(nuevoRegistro);
                          Navigator.pop(contextoHoja);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorPrimario,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Guardar rutina',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
