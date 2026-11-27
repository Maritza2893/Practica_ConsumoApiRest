
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../controllers/libro_controller.dart';
import '../widgets/libro_form.dart';

class EditarLibroScreen extends StatelessWidget {
  const EditarLibroScreen({
    super.key,
    required this.id,
  });

  final int id;

  @override
  Widget build(BuildContext context) {
    final c = context.read<LibroController>();
    final libro = c.buscarPorId(id);

    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    return Scaffold(

      // ENCABEZADO
      appBar: AppBar(
        title: Text('Editar libro #$id'),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.edit_outlined),
          ),
        ],
      ),

      body: SafeArea(
        child: libro == null

            // ESTADO: LIBRO NO ENCONTRADO
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      Container(
                        width: 100,
                        height: 100,

                        decoration: BoxDecoration(
                          color: colores.errorContainer,
                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          Icons.search_off_rounded,
                          size: 48,
                          color: colores.error,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        'Libro no encontrado',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.headlineMedium,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'No se encontró el libro con el '
                        'identificador #$id.',
                        textAlign: TextAlign.center,
                        style: tema.textTheme.bodyMedium
                            ?.copyWith(
                          color: colores.onSurfaceVariant,
                        ),
                      ),

                      const SizedBox(height: 24),

                      FilledButton.icon(
                        onPressed: () => context.go('/home'),

                        icon: const Icon(
                          Icons.arrow_back_rounded,
                        ),

                        label: const Text(
                          'Volver al catálogo',
                        ),
                      ),
                    ],
                  ),
                ),
              )

            // ESTADO: LIBRO ENCONTRADO
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 650,
                  ),

                  child: Column(
                    children: [

                      // PRESENTACIÓN DE LA PANTALLA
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
                                Icons.edit_note_rounded,
                                size: 46,
                                color: colores.primary,
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Título principal
                            Text(
                              'Actualizar libro',
                              textAlign: TextAlign.center,

                              style: tema.textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                color: colores.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Descripción
                            Text(
                              'Modifica la información del '
                              'libro seleccionado y guarda '
                              'los cambios.',

                              textAlign: TextAlign.center,

                              style: tema.textTheme.bodyMedium
                                  ?.copyWith(
                                color: colores.onSurfaceVariant,
                              ),
                            ),

                            const SizedBox(height: 12),

                            // IDENTIFICADOR DEL LIBRO
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),

                              decoration: BoxDecoration(
                                color: colores.secondary
                                    .withOpacity(0.25),

                                borderRadius:
                                    BorderRadius.circular(20),
                              ),

                              child: Row(
                                mainAxisSize: MainAxisSize.min,

                                children: [
                                  Icon(
                                    Icons.tag_rounded,
                                    size: 16,
                                    color: colores.primary,
                                  ),

                                  const SizedBox(width: 6),

                                  Text(
                                    'Identificador del libro: #$id',

                                    style: TextStyle(
                                      color: colores.primary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // FORMULARIO DE EDICIÓN
                      Expanded(
                        child: LibroForm(
                          inicial: libro,
                          textoBoton: 'Guardar cambios',
                          onGuardar: c.actualizar,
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
