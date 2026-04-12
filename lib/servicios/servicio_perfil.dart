import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modelos/modelo_perfil.dart';

class ServicioPerfil extends ChangeNotifier {
  ModeloPerfil? _perfil;
  static const String _clavePerfil = 'perfil_usuario';

  ModeloPerfil? get perfil => _perfil;

  bool get tienePerfil => _perfil != null;

  // Carga el perfil guardado en el dispositivo
  Future<void> cargarPerfil() async {
    final preferencias = await SharedPreferences.getInstance();
    final datoGuardado = preferencias.getString(_clavePerfil);
    if (datoGuardado != null) {
      final mapa = jsonDecode(datoGuardado) as Map<String, dynamic>;
      _perfil = ModeloPerfil.desdeMapa(mapa);
      notifyListeners();
    }
  }

  // Guarda el perfil en el dispositivo
  Future<void> guardarPerfil(ModeloPerfil nuevoPerfil) async {
    final preferencias = await SharedPreferences.getInstance();
    final datoJson = jsonEncode(nuevoPerfil.aMapa());
    await preferencias.setString(_clavePerfil, datoJson);
    _perfil = nuevoPerfil;
    notifyListeners();
  }

  // Elimina el perfil del dispositivo
  Future<void> eliminarPerfil() async {
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.remove(_clavePerfil);
    _perfil = null;
    notifyListeners();
  }
}
