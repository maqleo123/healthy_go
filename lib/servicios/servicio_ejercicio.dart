import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/modelo_ejercicio.dart';

class ServicioEjercicio extends ChangeNotifier {
  List<ModeloEjercicio> _registros = [];
  static const String _claveRegistros = 'registros_ejercicio';

  List<ModeloEjercicio> get registros => _registros;

  List<ModeloEjercicio> get registrosOrdenados {
    final lista = List<ModeloEjercicio>.from(_registros);
    lista.sort((a, b) => b.fecha.compareTo(a.fecha));
    return lista;
  }

  Future<void> cargarRegistros() async {
    final preferencias = await SharedPreferences.getInstance();
    final datoGuardado = preferencias.getString(_claveRegistros);
    if (datoGuardado != null) {
      final lista = jsonDecode(datoGuardado) as List;
      _registros = lista
          .map(
            (item) => ModeloEjercicio.desdeMapa(item as Map<String, dynamic>),
          )
          .toList();
      notifyListeners();
    }
  }

  Future<void> agregarRegistro(ModeloEjercicio registro) async {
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

  int get minutosSemana {
    final ahora = DateTime.now();
    final hace7dias = ahora.subtract(const Duration(days: 7));
    return _registros
        .where((r) => r.fecha.isAfter(hace7dias))
        .fold(0, (suma, r) => suma + r.duracionMinutos);
  }

  int get sesionesSemana {
    final ahora = DateTime.now();
    final hace7dias = ahora.subtract(const Duration(days: 7));
    return _registros.where((r) => r.fecha.isAfter(hace7dias)).length;
  }
}
