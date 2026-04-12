import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../modelos/modelo_comida.dart';
import '../../servicios/servicio_comidas.dart';

class PantallaComidas extends StatefulWidget {
  const PantallaComidas({super.key});

  @override
  State<PantallaComidas> createState() => _EstadoPantallaComidas();
}

class _EstadoPantallaComidas extends State<PantallaComidas> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<ServicioComidas>(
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
        title: const Text('Seguimiento de comidas', style: estiloTitulo),
      ),
      body: Consumer<ServicioComidas>(
        builder: (context, servicio, _) {
          return Column(
            children: [
              _resumenHoy(servicio),
              _graficasSemana(servicio),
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

  Widget _resumenHoy(ServicioComidas servicio) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Resumen de hoy', style: estiloSubtitulo),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _celdaNutriente(
                  etiqueta: 'Calorias',
                  valor: servicio.caloriasHoy.toStringAsFixed(0),
                  unidad: 'kcal',
                  color: colorSecundario,
                ),
              ),
              Expanded(
                child: _celdaNutriente(
                  etiqueta: 'Proteinas',
                  valor: servicio.proteinasHoy.toStringAsFixed(1),
                  unidad: 'g',
                  color: colorPrimario,
                ),
              ),
              Expanded(
                child: _celdaNutriente(
                  etiqueta: 'Carbohidratos',
                  valor: servicio.carbohidratosHoy.toStringAsFixed(1),
                  unidad: 'g',
                  color: const Color(0xFF5C6BC0),
                ),
              ),
              Expanded(
                child: _celdaNutriente(
                  etiqueta: 'Grasas',
                  valor: servicio.grasasHoy.toStringAsFixed(1),
                  unidad: 'g',
                  color: const Color(0xFF26A69A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _celdaNutriente({
    required String etiqueta,
    required String valor,
    required String unidad,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          valor,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(unidad, style: estiloSuave),
        const SizedBox(height: 2),
        Text(
          etiqueta,
          style: const TextStyle(fontSize: 10, color: colorTextoSuave),
        ),
      ],
    );
  }

  List<FlSpot> _spotsNutriente(
    ServicioComidas servicio,
    double Function(List<ModeloComida>) calcular,
  ) {
    final ahora = DateTime.now();
    final spots = <FlSpot>[];
    for (int i = 6; i >= 0; i--) {
      final dia = ahora.subtract(Duration(days: i));
      final registrosDia = servicio.registros
          .where(
            (r) =>
                r.fecha.year == dia.year &&
                r.fecha.month == dia.month &&
                r.fecha.day == dia.day,
          )
          .toList();
      spots.add(FlSpot((6 - i).toDouble(), calcular(registrosDia)));
    }
    return spots;
  }

  Widget _graficaLineal({
    required String etiqueta,
    required List<FlSpot> spots,
    required Color color,
    required String unidad,
  }) {
    final ahora = DateTime.now();
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 16, 8),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorBorde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$etiqueta ($unidad)',
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 80,
            child: LineChart(
              LineChartData(
                minY: 0,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval:
                      spots.map((s) => s.y).reduce((a, b) => a > b ? a : b) > 0
                      ? spots.map((s) => s.y).reduce((a, b) => a > b ? a : b) /
                            2
                      : 1,
                  getDrawingHorizontalLine: (_) =>
                      FlLine(color: colorBorde, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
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
                            fontSize: 9,
                            color: colorTextoSuave,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: color,
                    barWidth: 2,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                        radius: 3,
                        color: spot.y == 0 ? colorBorde : color,
                        strokeWidth: 0,
                        strokeColor: Colors.transparent,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: color.withOpacity(0.08),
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

  Widget _graficasSemana(ServicioComidas servicio) {
    final spotsCalorias = _spotsNutriente(
      servicio,
      (lista) => lista.fold(0.0, (s, r) => s + r.calorias),
    );
    final spotsProteinas = _spotsNutriente(
      servicio,
      (lista) => lista.fold(0.0, (s, r) => s + r.proteinas),
    );
    final spotsCarbohidratos = _spotsNutriente(
      servicio,
      (lista) => lista.fold(0.0, (s, r) => s + r.carbohidratos),
    );
    final spotsGrasas = _spotsNutriente(
      servicio,
      (lista) => lista.fold(0.0, (s, r) => s + r.grasas),
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ultimos 7 dias', style: estiloSuave),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _graficaLineal(
                  etiqueta: 'Calorias',
                  spots: spotsCalorias,
                  color: colorSecundario,
                  unidad: 'kcal',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _graficaLineal(
                  etiqueta: 'Proteinas',
                  spots: spotsProteinas,
                  color: colorPrimario,
                  unidad: 'g',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _graficaLineal(
                  etiqueta: 'Carbohidratos',
                  spots: spotsCarbohidratos,
                  color: const Color(0xFF5C6BC0),
                  unidad: 'g',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _graficaLineal(
                  etiqueta: 'Grasas',
                  spots: spotsGrasas,
                  color: const Color(0xFF26A69A),
                  unidad: 'g',
                ),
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
          Icon(Icons.restaurant_outlined, size: 64, color: colorBorde),
          SizedBox(height: 16),
          Text('Sin registros de comidas', style: estiloSuave),
          SizedBox(height: 8),
          Text('Toca el boton + para agregar uno', style: estiloSuave),
        ],
      ),
    );
  }

  Widget _listaRegistros(ServicioComidas servicio) {
    final registros = servicio.registrosOrdenados;
    final Map<String, List<ModeloComida>> agrupados = {};
    for (final r in registros) {
      final clave = DateFormat('dd MMM yyyy', 'es').format(r.fecha);
      agrupados.putIfAbsent(clave, () => []).add(r);
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: agrupados.length,
      itemBuilder: (context, indice) {
        final fecha = agrupados.keys.elementAt(indice);
        final items = agrupados[fecha]!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(fecha, style: estiloSubtitulo),
            ),
            ...items.map((r) => _tarjetaComida(r, servicio)),
          ],
        );
      },
    );
  }

  Color _colorTipoComida(String tipo) {
    switch (tipo) {
      case 'Desayuno':
        return const Color(0xFFFF7043);
      case 'Almuerzo':
        return colorPrimario;
      case 'Cena':
        return const Color(0xFF5C6BC0);
      case 'Merienda':
        return const Color(0xFF26A69A);
      default:
        return colorTextoSuave;
    }
  }

  Widget _tarjetaComida(ModeloComida registro, ServicioComidas servicio) {
    final color = _colorTipoComida(registro.tipoComida);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      registro.tipoComida,
                      style: TextStyle(
                        fontSize: 11,
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        registro.nombreAlimento,
                        style: estiloSubtitulo,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _etiquetaNutriente(
                      '${registro.calorias.toStringAsFixed(0)} kcal',
                      colorSecundario,
                    ),
                    const SizedBox(width: 6),
                    _etiquetaNutriente(
                      'P: ${registro.proteinas.toStringAsFixed(1)}g',
                      colorPrimario,
                    ),
                    const SizedBox(width: 6),
                    _etiquetaNutriente(
                      'Ch: ${registro.carbohidratos.toStringAsFixed(1)}g',
                      const Color(0xFF5C6BC0),
                    ),
                    const SizedBox(width: 6),
                    _etiquetaNutriente(
                      'G: ${registro.grasas.toStringAsFixed(1)}g',
                      const Color(0xFF26A69A),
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
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => servicio.eliminarRegistro(registro.id),
          ),
        ],
      ),
    );
  }

  Widget _etiquetaNutriente(String texto, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        texto,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void _mostrarFormulario(BuildContext context) {
    final nombreControl = TextEditingController();
    final caloriasControl = TextEditingController();
    final proteinasControl = TextEditingController();
    final carbohidratosControl = TextEditingController();
    final grasasControl = TextEditingController();
    final notasControl = TextEditingController();
    String tipoSeleccionado = 'Desayuno';
    DateTime fechaSeleccionada = DateTime.now();
    final formKey = GlobalKey<FormState>();

    final List<String> tipos = [
      'Desayuno',
      'Almuerzo',
      'Cena',
      'Merienda',
      'Otro',
    ];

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
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Registrar comida', style: estiloSubtitulo),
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
                      DropdownButtonFormField<String>(
                        value: tipoSeleccionado,
                        decoration: decoracionCampo('Tipo de comida'),
                        items: tipos
                            .map(
                              (t) => DropdownMenuItem(value: t, child: Text(t)),
                            )
                            .toList(),
                        onChanged: (valor) =>
                            actualizarHoja(() => tipoSeleccionado = valor!),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: nombreControl,
                        decoration: decoracionCampo(
                          'Alimento o platillo',
                          pista: 'Ejemplo: Avena con fruta',
                        ),
                        validator: (valor) => valor == null || valor.isEmpty
                            ? 'Ingresa el nombre del alimento'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: caloriasControl,
                        decoration: decoracionCampo('Calorias', pista: 'kcal'),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: (valor) => valor == null || valor.isEmpty
                            ? 'Ingresa las calorias'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: proteinasControl,
                              decoration: decoracionCampo(
                                'Proteinas',
                                pista: 'g',
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              validator: (valor) =>
                                  valor == null || valor.isEmpty
                                  ? 'Requerido'
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: carbohidratosControl,
                              decoration: decoracionCampo(
                                'Carbohidratos',
                                pista: 'g',
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              validator: (valor) =>
                                  valor == null || valor.isEmpty
                                  ? 'Requerido'
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextFormField(
                              controller: grasasControl,
                              decoration: decoracionCampo('Grasas', pista: 'g'),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              validator: (valor) =>
                                  valor == null || valor.isEmpty
                                  ? 'Requerido'
                                  : null,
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
                            if (!formKey.currentState!.validate()) return;
                            final nuevoRegistro = ModeloComida(
                              id: const Uuid().v4(),
                              fecha: fechaSeleccionada,
                              tipoComida: tipoSeleccionado,
                              nombreAlimento: nombreControl.text.trim(),
                              calorias: double.parse(
                                caloriasControl.text.trim(),
                              ),
                              proteinas: double.parse(
                                proteinasControl.text.trim(),
                              ),
                              carbohidratos: double.parse(
                                carbohidratosControl.text.trim(),
                              ),
                              grasas: double.parse(grasasControl.text.trim()),
                              notas: notasControl.text.trim().isEmpty
                                  ? null
                                  : notasControl.text.trim(),
                            );
                            Provider.of<ServicioComidas>(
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
                            'Guardar comida',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
