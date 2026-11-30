import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/libro_controller.dart';
import '../widgets/libro_form.dart';

class NuevoLibroScreen extends StatelessWidget {
  const NuevoLibroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.read<LibroController>();
    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo libro'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.library_add_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 650,
            ),
            child: Column(
              children: [
                if (MediaQuery.of(context).viewInsets.bottom == 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      24,
                      24,
                      24,
                      16,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: colores.secondary.withOpacity(0.30),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(
                            Icons.library_add_rounded,
                            size: 45,
                            color: colores.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Registrar libro',
                          style: tema.textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Completa la información para '
                          'agregar un nuevo libro al catálogo.',
                          textAlign: TextAlign.center,
                          style: tema.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: LibroForm(
                    textoBoton: 'Guardar libro',
                    onGuardar: c.crear,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
