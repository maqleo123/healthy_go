import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import '../../servicios/servicio_perfil.dart';
import '../../servicios/servicio_sueno.dart';
import '../../servicios/servicio_ejercicio.dart';
import '../../servicios/servicio_comidas.dart';
import 'pantalla_editar_perfil.dart';

class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    final servicioPerfil = Provider.of<ServicioPerfil>(context);
    final servicioSueno = Provider.of<ServicioSueno>(context);
    final servicioEjercicio = Provider.of<ServicioEjercicio>(context);
    final servicioComidas = Provider.of<ServicioComidas>(context);
    final perfil = servicioPerfil.perfil;

    if (perfil == null) {
      return const Scaffold(
        backgroundColor: colorFondo,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final imc = perfil.peso / (perfil.estatura * perfil.estatura);
    final categoriaImc = _categoriaImc(imc);

    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        backgroundColor: colorFondo,
        elevation: 0,
        title: const Text('Mi perfil', style: estiloTitulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: colorPrimario),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PantallaEditarPerfil()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta principal del perfil
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorPrimario,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child: Text(
                      perfil.nombre[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${perfil.nombre} ${perfil.apellido}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    perfil.objetivo,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.85),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Datos personales
            const Text('Datos personales', style: estiloSubtitulo),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorTarjeta,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorBorde),
              ),
              child: Column(
                children: [
                  _filaInfo('Edad', '${perfil.edad} años'),
                  const Divider(height: 20, color: colorBorde),
                  _filaInfo('Peso', '${perfil.peso} kg'),
                  const Divider(height: 20, color: colorBorde),
                  _filaInfo('Estatura', '${perfil.estatura} m'),
                  const Divider(height: 20, color: colorBorde),
                  _filaInfo('Genero', perfil.genero),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // IMC
            const Text('Indice de masa corporal', style: estiloSubtitulo),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorTarjeta,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorBorde),
              ),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: _colorImc(imc).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        imc.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: _colorImc(imc),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        categoriaImc,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _colorImc(imc),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Basado en tu peso y estatura',
                        style: estiloSuave,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Resumen de actividad
            const Text('Resumen de actividad', style: estiloSubtitulo),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _tarjetaActividad(
                    icono: Icons.bedtime,
                    valor: servicioSueno.registros.length.toString(),
                    etiqueta: 'Registros de sueno',
                    color: colorPrimario,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _tarjetaActividad(
                    icono: Icons.fitness_center,
                    valor: servicioEjercicio.sesionesSemana.toString(),
                    etiqueta: 'Sesiones esta semana',
                    color: colorSecundario,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _tarjetaActividad(
                    icono: Icons.restaurant,
                    valor: servicioComidas.registrosHoy.length.toString(),
                    etiqueta: 'Comidas hoy',
                    color: const Color(0xFF5C6BC0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _tarjetaActividad(
                    icono: Icons.local_fire_department,
                    valor: servicioComidas.caloriasHoy.toStringAsFixed(0),
                    etiqueta: 'Calorias hoy',
                    color: const Color(0xFF26A69A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _filaInfo(String etiqueta, String valor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(etiqueta, style: estiloSuave),
        Text(valor, style: estiloCuerpo),
      ],
    );
  }

  Widget _tarjetaActividad({
    required IconData icono,
    required String valor,
    required String etiqueta,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorBorde),
      ),
      child: Row(
        children: [
          Icon(icono, color: color, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  valor,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  etiqueta,
                  style: const TextStyle(fontSize: 11, color: colorTextoSuave),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _categoriaImc(double imc) {
    if (imc < 18.5) return 'Bajo peso';
    if (imc < 25) return 'Peso normal';
    if (imc < 30) return 'Sobrepeso';
    return 'Obesidad';
  }

  Color _colorImc(double imc) {
    if (imc < 18.5) return const Color(0xFF5C6BC0);
    if (imc < 25) return colorPrimario;
    if (imc < 30) return colorSecundario;
    return colorError;
  }
}
