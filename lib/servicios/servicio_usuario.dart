import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ServicioUsuario extends ChangeNotifier {
  String _nombre = '';
  String _apellido = '';
  int _edad = 0;
  double _peso = 0;
  double _estatura = 0;
  bool _perfilCompleto = false;

  String get nombre => _nombre;
  String get apellido => _apellido;
  int get edad => _edad;
  double get peso => _peso;
  double get estatura => _estatura;
  bool get perfilCompleto => _perfilCompleto;

  // Carga los datos guardados al iniciar la app
  Future<void> cargarDatos() async {
    final preferencias = await SharedPreferences.getInstance();
    _nombre = preferencias.getString('nombre') ?? '';
    _apellido = preferencias.getString('apellido') ?? '';
    _edad = preferencias.getInt('edad') ?? 0;
    _peso = preferencias.getDouble('peso') ?? 0;
    _estatura = preferencias.getDouble('estatura') ?? 0;
    _perfilCompleto = preferencias.getBool('perfilCompleto') ?? false;
    notifyListeners();
  }

  // Guarda los datos del perfil en local
  Future<void> guardarPerfil({
    required String nombre,
    required String apellido,
    required int edad,
    required double peso,
    required double estatura,
  }) async {
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.setString('nombre', nombre);
    await preferencias.setString('apellido', apellido);
    await preferencias.setInt('edad', edad);
    await preferencias.setDouble('peso', peso);
    await preferencias.setDouble('estatura', estatura);
    await preferencias.setBool('perfilCompleto', true);

    _nombre = nombre;
    _apellido = apellido;
    _edad = edad;
    _peso = peso;
    _estatura = estatura;
    _perfilCompleto = true;
    notifyListeners();
  }

  // Cierra sesion y borra los datos
  Future<void> cerrarSesion() async {
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.clear();
    _nombre = '';
    _apellido = '';
    _edad = 0;
    _peso = 0;
    _estatura = 0;
    _perfilCompleto = false;
    notifyListeners();
  }
}
