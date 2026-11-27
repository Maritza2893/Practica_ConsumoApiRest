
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
      // ENCABEZADO
      appBar: AppBar(
        title: const Text('Nuevo libro'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.book_outlined),
          ),
        ],
      ),

      // CONTENIDO PRINCIPAL
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 650,
            ),

            child: Column(
              children: [

                // PRESENTACIÓN DEL FORMULARIO
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    24, 24, 24, 16,
                  ),

                  child: Column(
                    children: [

                      // Icono principal
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: colores.secondary
                              .withOpacity(0.30),
                          borderRadius:
                              BorderRadius.circular(24),
                        ),
                        child: Icon(
                          Icons.library_add_rounded,
                          size: 40,
                          color: colores.primary,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Título
                      Text(
                        'Registrar libro',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.headlineMedium
                            ?.copyWith(
                          color: colores.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Descripción
                      Text(
                        'Completa la información para agregar '
                        'un nuevo libro al catálogo.',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.bodyMedium
                            ?.copyWith(
                          color: colores.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                // FORMULARIO DE REGISTRO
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
