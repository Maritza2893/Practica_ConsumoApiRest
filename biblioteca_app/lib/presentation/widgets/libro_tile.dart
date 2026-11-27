
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../domain/models/libro.dart';
import '../controllers/libro_controller.dart';

class LibroTile extends StatelessWidget {
  const LibroTile({super.key, required this.libro});

  final Libro libro;

  // CONFIRMAR ELIMINACIÓN DEL LIBRO
  
Future<void> _confirmarEliminar(
  BuildContext context,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final controller = context.read<LibroController>();
  final colores = Theme.of(context).colorScheme;

  final confirmar = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),

      icon: Icon(
        Icons.delete_outline_rounded,
        size: 48,
        color: colores.error,
      ),

      title: const Text(
        '¿Eliminar libro?',
        textAlign: TextAlign.center,
      ),

      content: Text(
        '¿Deseas eliminar "${libro.titulo}"?\n\n'
        'Esta acción no se puede deshacer.',
        textAlign: TextAlign.center,
      ),

      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancelar'),
        ),

        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: colores.error,
            foregroundColor: colores.onError,
          ),
          onPressed: () => Navigator.pop(ctx, true),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Eliminar'),
        ),
      ],
    ),
  );

  if (confirmar != true || !context.mounted) return;

  final error = await controller.eliminar(libro.id!);

  if (!messenger.mounted) return;

  messenger.showSnackBar(
    SnackBar(
      backgroundColor: error == null
          ? const Color(0xFF28734E)
          : colores.error,
      content: Row(
        children: [
          Icon(
            error == null
                ? Icons.check_circle_outline
                : Icons.error_outline,
            color: error == null
                ? Colors.white
                : colores.onError,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              error ?? 'Libro eliminado correctamente',
              style: TextStyle(
                color: error == null
                    ? Colors.white
                    : colores.onError,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

@override
Widget build(BuildContext context) {
  final tema = Theme.of(context);
  final colores = tema.colorScheme;

  final colorEstado = libro.disponible
      ? (tema.brightness == Brightness.dark
          ? const Color(0xFFA5D6A7)
          : const Color(0xFF28734E))
      : colores.error;

  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 70,
              decoration: BoxDecoration(
                color: colores.secondary.withOpacity(0.30),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                color: colores.primary,
                size: 32,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    libro.titulo,
                    style: tema.textTheme.titleLarge,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    libro.autor,
                    style: tema.textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Publicado en ${libro.anio}',
                    style: tema.textTheme.bodySmall,
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorEstado.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      libro.disponible
                          ? 'Disponible'
                          : 'No disponible',
                      style: TextStyle(
                        color: colorEstado,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        const Divider(),

        Wrap(
          spacing: 12,
          children: [
            TextButton.icon(
              onPressed: () =>
                  context.push('/editar/${libro.id}'),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Editar'),
            ),

            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: colores.error,
              ),
              onPressed: () =>
                  _confirmarEliminar(context),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Eliminar'),
            ),
          ],
        ),
      ],
    ),
  );
}
}
