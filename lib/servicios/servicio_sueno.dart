import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/modelo_sueno.dart';

class ServicioSueno extends ChangeNotifier {
  List<ModeloSueno> _registros = [];
  static const String _claveRegistros = 'registros_sueno';

  List<ModeloSueno> get registros => _registros;

  // Devuelve los registros ordenados del mas reciente al mas antiguo
  List<ModeloSueno> get registrosOrdenados {
    final lista = List<ModeloSueno>.from(_registros);
    lista.sort((a, b) => b.fecha.compareTo(a.fecha));
    return lista;
  }

  Future<void> cargarRegistros() async {
    final preferencias = await SharedPreferences.getInstance();
    final datoGuardado = preferencias.getString(_claveRegistros);
    if (datoGuardado != null) {
      final lista = jsonDecode(datoGuardado) as List;
      _registros = lista
          .map((item) => ModeloSueno.desdeMapa(item as Map<String, dynamic>))
          .toList();
      notifyListeners();
    }
  }

  Future<void> agregarRegistro(ModeloSueno registro) async {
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

  // Promedio de horas dormidas de los ultimos 7 dias
  double get promedioSemanal {
    if (_registros.isEmpty) return 0;
    final ahora = DateTime.now();
    final hace7dias = ahora.subtract(const Duration(days: 7));
    final recientes = _registros
        .where((r) => r.fecha.isAfter(hace7dias))
        .toList();
    if (recientes.isEmpty) return 0;
    final total = recientes.fold(0.0, (suma, r) => suma + r.horasDormidas);
    return total / recientes.length;
  }
}
