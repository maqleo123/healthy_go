import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'constantes/colores.dart';
import 'servicios/servicio_perfil.dart';
import 'servicios/servicio_sueno.dart';
import 'servicios/servicio_ejercicio.dart';
import 'servicios/servicio_comidas.dart';
import 'pantallas/pantalla_carga.dart';
import 'pantallas/perfil/pantalla_bienvenida.dart';
import 'pantallas/pantalla_principal.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es', null);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ServicioPerfil()),
        ChangeNotifierProvider(create: (_) => ServicioSueno()),
        ChangeNotifierProvider(create: (_) => ServicioEjercicio()),
        ChangeNotifierProvider(create: (_) => ServicioComidas()),
      ],
      child: const AplicacionHealthyGo(),
    ),
  );
}

class AplicacionHealthyGo extends StatelessWidget {
  const AplicacionHealthyGo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Healthy Go',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: colorPrimario,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: colorFondo,
        useMaterial3: true,
      ),
      home: const PantallaDecision(),
    );
  }
}

class PantallaDecision extends StatefulWidget {
  const PantallaDecision({super.key});

  @override
  State<PantallaDecision> createState() => _EstadoPantallaDecision();
}

class _EstadoPantallaDecision extends State<PantallaDecision> {
  bool _cargando = true;
  bool _tienePerfil = false;

  @override
  void initState() {
    super.initState();
    _iniciar();
  }

  Future<void> _iniciar() async {
    // Carga minima de 2 segundos para que se vea la pantalla de carga
    await Future.wait([
      _verificarPerfil(),
      Future.delayed(const Duration(seconds: 2)),
    ]);
    setState(() => _cargando = false);
  }

  Future<void> _verificarPerfil() async {
    final servicio = Provider.of<ServicioPerfil>(context, listen: false);
    await servicio.cargarPerfil();
    _tienePerfil = servicio.tienePerfil;
  }

  @override
  Widget build(BuildContext context) {
    if (_cargando) return const PantallaCarga();
    return _tienePerfil ? PantallaPrincipal() : const PantallaBienvenida();
  }
}
