
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../networking/dio_client.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _cargando = true;
  bool _conexionOk = false;

  @override
  void initState() {
    super.initState();
    _iniciar();
  }

  Future<void> _iniciar() async {
    bool ok = false;

    try {
      ok = await context
          .read<DioClient>()
          .probarConexion();
    } catch (_) {
      ok = false;
    }

    if (!mounted) return;

    setState(() {
      _conexionOk = ok;
      _cargando = false;
    });

    await Future.delayed(
      const Duration(milliseconds: 1200),
    );

    if (!mounted) return;

    context.go('/home');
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
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: colores.secondary
                              .withOpacity(0.30),
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        child: Icon(
                          Icons.local_library_rounded,
                          size: 65,
                          color: colores.primary,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Biblioteca ITT',
                        style: tema.textTheme.headlineMedium,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Tu espacio de conocimiento',
                        style: tema.textTheme.bodyMedium,
                      ),

                      const SizedBox(height: 40),

                      if (_cargando)
                        const CircularProgressIndicator()
                      else
                        Icon(
                          _conexionOk
                              ? Icons.check_circle_outline
                              : Icons.wifi_off,
                          size: 35,
                          color: _conexionOk
                              ? Colors.green
                              : colores.error,
                        ),

                      const SizedBox(height: 12),

                      Text(
                        _cargando
                            ? 'Conectando con el servidor...'
                            : _conexionOk
                                ? 'Conexión OK'
                                : 'Sin conexión con el servidor',
                      ),
                    ],
                  ),
                ),
              ),

              const Text(
                'Instituto Tecnológico de Tlaxiaco',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 6),

              Text(
                'Biblioteca digital · V 1.0',
                style: tema.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
