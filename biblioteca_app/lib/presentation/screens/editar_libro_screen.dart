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
            ? Center(
                child: SingleChildScrollView(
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
                        style: tema.textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No se encontró el libro con '
                        'el identificador #$id.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => context.go('/home'),
                        icon: const Icon(
                          Icons.arrow_back,
                        ),
                        label: const Text(
                          'Volver al catálogo',
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Center(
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
                                  Icons.edit_note_rounded,
                                  size: 46,
                                  color: colores.primary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Actualizar libro',
                                style: tema.textTheme.headlineMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Modifica la información del '
                                'libro seleccionado y guarda '
                                'los cambios.',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: colores.secondary.withOpacity(0.25),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Identificador del libro: #$id',
                                  style: TextStyle(
                                    color: colores.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
