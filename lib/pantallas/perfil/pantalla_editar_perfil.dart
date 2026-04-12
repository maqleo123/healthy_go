import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../modelos/modelo_perfil.dart';
import '../../servicios/servicio_perfil.dart';

class PantallaEditarPerfil extends StatefulWidget {
  const PantallaEditarPerfil({super.key});

  @override
  State<PantallaEditarPerfil> createState() => _EstadoPantallaEditarPerfil();
}

class _EstadoPantallaEditarPerfil extends State<PantallaEditarPerfil> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreControl;
  late TextEditingController _apellidoControl;
  late TextEditingController _edadControl;
  late TextEditingController _pesoControl;
  late TextEditingController _estaturaControl;
  late String _generoSeleccionado;
  late String _objetivoSeleccionado;
  bool _guardando = false;

  final List<String> _generos = ['Masculino', 'Femenino', 'Prefiero no decir'];
  final List<String> _objetivos = [
    'Mejorar mi bienestar general',
    'Reducir el estres',
    'Dormir mejor',
    'Mantener una rutina saludable',
  ];

  @override
  void initState() {
    super.initState();
    final perfil = Provider.of<ServicioPerfil>(context, listen: false).perfil!;
    _nombreControl = TextEditingController(text: perfil.nombre);
    _apellidoControl = TextEditingController(text: perfil.apellido);
    _edadControl = TextEditingController(text: perfil.edad.toString());
    _pesoControl = TextEditingController(text: perfil.peso.toString());
    _estaturaControl = TextEditingController(text: perfil.estatura.toString());
    _generoSeleccionado = perfil.genero;
    _objetivoSeleccionado = perfil.objetivo;
  }

  @override
  void dispose() {
    _nombreControl.dispose();
    _apellidoControl.dispose();
    _edadControl.dispose();
    _pesoControl.dispose();
    _estaturaControl.dispose();
    super.dispose();
  }

  Future<void> _guardarCambios() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);

    final perfilActualizado = ModeloPerfil(
      nombre: _nombreControl.text.trim(),
      apellido: _apellidoControl.text.trim(),
      edad: int.parse(_edadControl.text.trim()),
      peso: double.parse(_pesoControl.text.trim()),
      estatura: double.parse(_estaturaControl.text.trim()),
      genero: _generoSeleccionado,
      objetivo: _objetivoSeleccionado,
    );

    await Provider.of<ServicioPerfil>(
      context,
      listen: false,
    ).guardarPerfil(perfilActualizado);

    setState(() => _guardando = false);

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Editar perfil', style: estiloTitulo),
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
                decoration: decoracionCampo('Edad', pista: 'Anos'),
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
                  onPressed: _guardando ? null : _guardarCambios,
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
                          'Guardar cambios',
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
