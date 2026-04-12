import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/modelo_comida.dart';

class ServicioComidas extends ChangeNotifier {
  List<ModeloComida> _registros = [];
  static const String _claveRegistros = 'registros_comidas';

  List<ModeloComida> get registros => _registros;

  List<ModeloComida> get registrosOrdenados {
    final lista = List<ModeloComida>.from(_registros);
    lista.sort((a, b) => b.fecha.compareTo(a.fecha));
    return lista;
  }

  List<ModeloComida> get registrosHoy {
    final hoy = DateTime.now();
    return _registros
        .where(
          (r) =>
              r.fecha.year == hoy.year &&
              r.fecha.month == hoy.month &&
              r.fecha.day == hoy.day,
        )
        .toList();
  }

  Future<void> cargarRegistros() async {
    final preferencias = await SharedPreferences.getInstance();
    final datoGuardado = preferencias.getString(_claveRegistros);
    if (datoGuardado != null) {
      final lista = jsonDecode(datoGuardado) as List;
      _registros = lista
          .map((item) => ModeloComida.desdeMapa(item as Map<String, dynamic>))
          .toList();
      notifyListeners();
    }
  }

  Future<void> agregarRegistro(ModeloComida registro) async {
    _registros.add(registro);
    await _guardarEnLocal();
    notifyListeners();
  }

  Future<void> eliminarRegistro(String id) async {
    _registros.removeWhere((r) => r.id == id);
    await _guardarEnLocal();
    notifyListeners();
  }

  Future<void> _guardarEnLocal() async {
    final preferencias = await SharedPreferences.getInstance();
    final listaJson = _registros.map((r) => r.aMapa()).toList();
    await preferencias.setString(_claveRegistros, jsonEncode(listaJson));
  }

  double get caloriasHoy =>
      registrosHoy.fold(0, (suma, r) => suma + r.calorias);
  double get proteinasHoy =>
      registrosHoy.fold(0, (suma, r) => suma + r.proteinas);
  double get carbohidratosHoy =>
      registrosHoy.fold(0, (suma, r) => suma + r.carbohidratos);
  double get grasasHoy => registrosHoy.fold(0, (suma, r) => suma + r.grasas);
}
