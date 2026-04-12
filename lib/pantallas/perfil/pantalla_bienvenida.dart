import 'package:flutter/material.dart';
import '../../constantes/colores.dart';
import '../../constantes/estilos.dart';
import 'pantalla_registro_perfil.dart';

class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              // Logo de la aplicacion
              Image.asset(
                'assets/imagenes/logo.png',
                width: 130,
                height: 130,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: colorPrimario.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.favorite_outline,
                      size: 64,
                      color: colorPrimario,
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              const Text(
                'Healthy Go',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: colorPrimario,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tu compañero de salud mental y bienestar',
                style: estiloSuave,
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PantallaRegistroPerfil(),
                      ),
                    );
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
                    'Crear mi perfil',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
