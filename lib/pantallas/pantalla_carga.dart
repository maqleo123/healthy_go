import 'package:flutter/material.dart';
import '../../constantes/colores.dart';

class PantallaCarga extends StatefulWidget {
  const PantallaCarga({super.key});

  @override
  State<PantallaCarga> createState() => _EstadoPantallaCarga();
}

class _EstadoPantallaCarga extends State<PantallaCarga>
    with SingleTickerProviderStateMixin {
  late AnimationController _controladorAnimacion;
  late Animation<double> _animacionOpacidad;
  late Animation<double> _animacionEscala;

  @override
  void initState() {
    super.initState();
    _controladorAnimacion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _animacionOpacidad = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controladorAnimacion,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _animacionEscala = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _controladorAnimacion,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _controladorAnimacion.forward();
  }

  @override
  void dispose() {
    _controladorAnimacion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: Center(
        child: AnimatedBuilder(
          animation: _controladorAnimacion,
          builder: (context, child) {
            return Opacity(
              opacity: _animacionOpacidad.value,
              child: Transform.scale(
                scale: _animacionEscala.value,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/imagenes/logo.png',
                      width: 110,
                      height: 110,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            color: colorPrimario.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.favorite_outline,
                            size: 56,
                            color: colorPrimario,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Healthy Go',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colorPrimario,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tu compañero de bienestar',
                      style: TextStyle(fontSize: 14, color: colorTextoSuave),
                    ),
                    const SizedBox(height: 48),
                    SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        color: colorPrimario,
                        strokeWidth: 2.5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
