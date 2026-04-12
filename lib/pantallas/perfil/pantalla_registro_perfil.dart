import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../modelos/modelo_perfil.dart';
import '../../servicios/servicio_perfil.dart';
import '../pantalla_principal.dart';

class PantallaRegistroPerfil extends StatefulWidget {
  const PantallaRegistroPerfil({super.key});

  @override
  State<PantallaRegistroPerfil> createState() =>
      _EstadoPantallaRegistroPerfil();
}

class _EstadoPantallaRegistroPerfil extends State<PantallaRegistroPerfil> {
  final _formKey = GlobalKey<FormState>();
  final _nombreControl = TextEditingController();
  final _apellidoControl = TextEditingController();
  final _edadControl = TextEditingController();
  final _pesoControl = TextEditingController();
  final _estaturaControl = TextEditingController();
  String _generoSeleccionado = 'Masculino';
  String _objetivoSeleccionado = 'Mejorar mi bienestar general';
  bool _guardando = false;

  final List<String> _generos = ['Masculino', 'Femenino', 'Prefiero no decir'];
  final List<String> _objetivos = [
    'Mejorar mi bienestar general',
    'Reducir el estres',
    'Dormir mejor',
    'Mantener una rutina saludable',
  ];

  @override
  void dispose() {
    _nombreControl.dispose();
    _apellidoControl.dispose();
    _edadControl.dispose();
    _pesoControl.dispose();
    _estaturaControl.dispose();
    super.dispose();
  }

  Future<void> _guardarPerfil() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);

    final nuevoPerfil = ModeloPerfil(
      nombre: _nombreControl.text.trim(),
      apellido: _apellidoControl.text.trim(),
      edad: int.parse(_edadControl.text.trim()),
      peso: double.parse(_pesoControl.text.trim()),
      estatura: double.parse(_estaturaControl.text.trim()),
      genero: _generoSeleccionado,
      objetivo: _objetivoSeleccionado,
    );

    final servicio = Provider.of<ServicioPerfil>(context, listen: false);
    await servicio.guardarPerfil(nuevoPerfil);

    setState(() => _guardando = false);

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => PantallaPrincipal()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Crear perfil', style: estiloTitulo),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Datos personales', style: estiloSubtitulo),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nombreControl,
                decoration: decoracionCampo('Nombre'),
                validator: (valor) =>
                    valor == null || valor.isEmpty ? 'Ingresa tu nombre' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _apellidoControl,
                decoration: decoracionCampo('Apellido'),
                validator: (valor) => valor == null || valor.isEmpty
                    ? 'Ingresa tu apellido'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _edadControl,
                decoration: decoracionCampo('Edad', pista: 'Años'),
                keyboardType: TextInputType.number,
                validator: (valor) =>
                    valor == null || valor.isEmpty ? 'Ingresa tu edad' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pesoControl,
                decoration: decoracionCampo('Peso', pista: 'Kilogramos'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (valor) =>
                    valor == null || valor.isEmpty ? 'Ingresa tu peso' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _estaturaControl,
                decoration: decoracionCampo(
                  'Estatura',
                  pista: 'Metros, ejemplo: 1.75',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (valor) => valor == null || valor.isEmpty
                    ? 'Ingresa tu estatura'
                    : null,
              ),
              const SizedBox(height: 20),
              const Text('Genero', style: estiloSuave),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _generoSeleccionado,
                decoration: decoracionCampo(''),
                items: _generos
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (valor) =>
                    setState(() => _generoSeleccionado = valor!),
              ),
              const SizedBox(height: 20),
              const Text('Objetivo principal', style: estiloSuave),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _objetivoSeleccionado,
                decoration: decoracionCampo(''),
                items: _objetivos
                    .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                    .toList(),
                onChanged: (valor) =>
                    setState(() => _objetivoSeleccionado = valor!),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _guardando ? null : _guardarPerfil,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorPrimario,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _guardando
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Guardar perfil',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
