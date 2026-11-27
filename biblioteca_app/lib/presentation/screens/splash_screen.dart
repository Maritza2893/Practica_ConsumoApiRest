
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../networking/dio_client.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _estado = 'Conectando con la API...';

  bool _cargando = true;
  bool _conexionOk = false;

  @override
  void initState() {
    super.initState();
    _iniciar();
  }

  // Comprobar la conexión con Spring Boot
  Future<void> _iniciar() async {
    final ok = await context.read<DioClient>().probarConexion();

    if (!mounted) return;

    setState(() {
      _conexionOk = ok;
      _cargando = false;

      _estado = ok
          ? 'Conexión OK'
          : 'Sin conexión con la API';
    });

    await Future.delayed(
      const Duration(milliseconds: 1200),
    );

    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [

              // Contenido principal
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // Icono de la biblioteca
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: colores.secondary
                              .withOpacity(0.25),
                          borderRadius:
                              BorderRadius.circular(32),
                        ),
                        child: Icon(
                          Icons.local_library_rounded,
                          size: 65,
                          color: colores.primary,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Nombre de la aplicación
                      Text(
                        'Biblioteca ITT',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.headlineLarge
                            ?.copyWith(
                          color: colores.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Eslogan
                      Text(
                        'Tu espacio de conocimiento',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.bodyLarge
                            ?.copyWith(
                          color: colores.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Indicador de conexión
                      if (_cargando)
                        SizedBox(
                          width: 32,
                          height: 32,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: colores.primary,
                          ),
                        )
                      else
                        Icon(
                          _conexionOk
                              ? Icons.check_circle_outline
                              : Icons.wifi_off_rounded,
                          size: 36,
                          color: _conexionOk
                              ? Colors.green
                              : colores.error,
                        ),

                      const SizedBox(height: 16),

                      // Estado de la conexión
                      Text(
                        _estado,
                        textAlign: TextAlign.center,
                        style: tema.textTheme.bodyMedium
                            ?.copyWith(
                          color: _cargando
                              ? colores.onSurfaceVariant
                              : _conexionOk
                                  ? Colors.green
                                  : colores.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Información institucional
              Text(
                'Instituto Tecnológico de Tlaxiaco',
                textAlign: TextAlign.center,
                style: tema.textTheme.bodyMedium
                    ?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Biblioteca digital · V 1.0',
                style: tema.textTheme.bodySmall
                    ?.copyWith(
                  color: colores.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
