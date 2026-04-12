import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../modelos/modelo_sueno.dart';
import '../../servicios/servicio_sueno.dart';

class PantallaSueno extends StatefulWidget {
  const PantallaSueno({super.key});

  @override
  State<PantallaSueno> createState() => _EstadoPantallaSueno();
}

class _EstadoPantallaSueno extends State<PantallaSueno> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          Provider.of<ServicioSueno>(context, listen: false).cargarRegistros(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Registro de sueño', style: estiloTitulo),
      ),
      body: Consumer<ServicioSueno>(
        builder: (context, servicio, _) {
          return Column(
            children: [
              _graficaSemanal(servicio),
              _tarjetaResumen(servicio),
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

  Widget _graficaSemanal(ServicioSueno servicio) {
    final ahora = DateTime.now();
    final spots = <FlSpot>[];

    for (int i = 6; i >= 0; i--) {
      final dia = ahora.subtract(Duration(days: i));
      final registrosDia = servicio.registros.where(
        (r) =>
            r.fecha.year == dia.year &&
            r.fecha.month == dia.month &&
            r.fecha.day == dia.day,
      );
      final horas = registrosDia.isNotEmpty
          ? registrosDia.first.horasDormidas
          : 0.0;
      spots.add(FlSpot((6 - i).toDouble(), horas));
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.fromLTRB(12, 16, 16, 8),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ultimos 7 dias', style: estiloSuave),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: 12,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 3,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: colorBorde, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 3,
                      reservedSize: 28,
                      getTitlesWidget: (valor, _) => Text(
                        '${valor.toInt()}h',
                        style: const TextStyle(
                          fontSize: 10,
                          color: colorTextoSuave,
                        ),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (valor, _) {
                        final dia = ahora.subtract(
                          Duration(days: 6 - valor.toInt()),
                        );
                        return Text(
                          DateFormat('E', 'es').format(dia),
                          style: const TextStyle(
                            fontSize: 10,
                            color: colorTextoSuave,
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: colorPrimario,
                    barWidth: 2.5,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                        radius: 3,
                        color: spot.y == 0 ? colorBorde : colorPrimario,
                        strokeWidth: 0,
                        strokeColor: Colors.transparent,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: colorPrimario.withOpacity(0.08),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaResumen(ServicioSueno servicio) {
    final promedio = servicio.promedioSemanal;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorVerdeSuave,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        children: [
          const Icon(Icons.bedtime, color: colorPrimario, size: 36),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Promedio semanal', style: estiloSuave),
              Text(
                promedio == 0
                    ? 'Sin registros'
                    : '${promedio.toStringAsFixed(1)} horas',
                style: estiloSubtitulo,
              ),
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
          Icon(Icons.bedtime_outlined, size: 64, color: colorBorde),
          SizedBox(height: 16),
          Text('Sin registros de sueño', style: estiloSuave),
          SizedBox(height: 8),
          Text('Toca el boton + para agregar uno', style: estiloSuave),
        ],
      ),
    );
  }

  Widget _listaRegistros(ServicioSueno servicio) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: servicio.registrosOrdenados.length,
      itemBuilder: (context, indice) {
        final registro = servicio.registrosOrdenados[indice];
        return _tarjetaRegistro(registro, servicio);
      },
    );
  }

  Color _colorCalidad(String calidad) {
    switch (calidad) {
      case 'Muy buena':
        return colorPrimario;
      case 'Buena':
        return colorSecundario;
      case 'Regular':
        return Colors.orange;
      default:
        return colorError;
    }
  }

  Widget _tarjetaRegistro(ModeloSueno registro, ServicioSueno servicio) {
    final formato = DateFormat('dd MMM yyyy', 'es');
    final formatoHora = DateFormat('HH:mm');
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colorVerdeSuave,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${registro.horasDormidas.toStringAsFixed(1)}h',
                style: const TextStyle(
                  color: colorPrimario,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(formato.format(registro.fecha), style: estiloCuerpo),
                const SizedBox(height: 4),
                Text(
                  '${formatoHora.format(registro.horaDormir)} - ${formatoHora.format(registro.horaDespertar)}',
                  style: estiloSuave,
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: _colorCalidad(
                      registro.calidadSueno,
                    ).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    registro.calidadSueno,
                    style: TextStyle(
                      fontSize: 12,
                      color: _colorCalidad(registro.calidadSueno),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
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

  void _mostrarFormulario(BuildContext context) {
    final notasControl = TextEditingController();
    DateTime fechaSeleccionada = DateTime.now();
    TimeOfDay horaDormir = const TimeOfDay(hour: 22, minute: 0);
    TimeOfDay horaDespertar = const TimeOfDay(hour: 6, minute: 0);
    final formKey = GlobalKey<FormState>();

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
                    const Text(
                      'Nuevo registro de sueno',
                      style: estiloSubtitulo,
                    ),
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
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final seleccion = await showTimePicker(
                                context: contextoHoja,
                                initialTime: horaDormir,
                              );
                              if (seleccion != null) {
                                actualizarHoja(() => horaDormir = seleccion);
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Me dormi', style: estiloSuave),
                                  const SizedBox(height: 4),
                                  Text(
                                    horaDormir.format(contextoHoja),
                                    style: estiloSubtitulo,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final seleccion = await showTimePicker(
                                context: contextoHoja,
                                initialTime: horaDespertar,
                              );
                              if (seleccion != null) {
                                actualizarHoja(() => horaDespertar = seleccion);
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Me desperte', style: estiloSuave),
                                  const SizedBox(height: 4),
                                  Text(
                                    horaDespertar.format(contextoHoja),
                                    style: estiloSubtitulo,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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
                          final base = fechaSeleccionada;
                          final dormir = DateTime(
                            base.year,
                            base.month,
                            base.day,
                            horaDormir.hour,
                            horaDormir.minute,
                          );
                          final despertar = DateTime(
                            base.year,
                            base.month,
                            base.day,
                            horaDespertar.hour,
                            horaDespertar.minute,
                          );
                          final horas = ModeloSueno.calcularHoras(
                            dormir,
                            despertar,
                          );
                          final calidad = ModeloSueno.evaluarCalidad(horas);
                          final nuevoRegistro = ModeloSueno(
                            id: const Uuid().v4(),
                            fecha: fechaSeleccionada,
                            horaDormir: dormir,
                            horaDespertar: despertar,
                            horasDormidas: horas,
                            calidadSueno: calidad,
                            notas: notasControl.text.trim().isEmpty
                                ? null
                                : notasControl.text.trim(),
                          );
                          Provider.of<ServicioSueno>(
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
                          'Guardar registro',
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
