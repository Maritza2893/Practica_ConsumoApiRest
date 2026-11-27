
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

        // Icono de eliminación
        icon: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colores.errorContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.delete_outline_rounded,
            size: 36,
            color: colores.error,
          ),
        ),

        title: const Text(
          '¿Eliminar libro?',
          textAlign: TextAlign.center,
        ),

        content: Text(
          '¿Deseas eliminar "${libro.titulo}" '
          'del catálogo?\n\n'
          'Esta acción no se puede deshacer.',
          textAlign: TextAlign.center,
        ),

        actionsAlignment: MainAxisAlignment.center,

        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),

          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colores.error,
              foregroundColor: colores.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    // Llamar al controller para eliminar
    final error = await controller.eliminar(libro.id!);

    if (!messenger.mounted) return;

    // Mostrar resultado de la operación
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
                error ?? 'Libro eliminado',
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

    final oscuro = tema.brightness == Brightness.dark;

    // Color según la disponibilidad del libro
    final colorEstado = libro.disponible
        ? (oscuro
            ? const Color(0xFFA5D6A7)
            : const Color(0xFF28734E))
        : colores.error;

    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          // INFORMACIÓN DEL LIBRO
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // Icono representativo del libro
              Container(
                width: 70,
                height: 96,

                decoration: BoxDecoration(
                  color: colores.secondary.withOpacity(0.30),
                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(
                  Icons.menu_book_rounded,
                  size: 36,
                  color: colores.primary,
                ),
              ),

              const SizedBox(width: 16),

              // Datos del libro
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    // Título
                    Text(
                      libro.titulo,
                      style: tema.textTheme.titleMedium
                          ?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Autor
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline_rounded,
                          size: 16,
                          color: colores.onSurfaceVariant,
                        ),

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            libro.autor,
                            style: TextStyle(
                              color: colores.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // Año de publicación
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 15,
                          color: colores.onSurfaceVariant,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          '${libro.anio}',
                          style: TextStyle(
                            color: colores.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Etiqueta de disponibilidad
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: colorEstado.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(
                            libro.disponible
                                ? Icons.check_circle_outline
                                : Icons.access_time_rounded,
                            size: 14,
                            color: colorEstado,
                          ),

                          const SizedBox(width: 5),

                          Flexible(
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
              ),
            ],
          ),

          const SizedBox(height: 12),

          Divider(
            color: colores.outlineVariant,
            thickness: 1,
          ),

          const SizedBox(height: 8),

          // BOTONES DE ACCIÓN
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              spacing: 10,
              runSpacing: 8,

              children: [

                // Botón EDITAR (PUT)
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: colores.primary,
                    backgroundColor:
                        colores.primary.withOpacity(0.08),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),

                  onPressed: () =>
                      context.push('/editar/${libro.id}'),

                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 18,
                  ),

                  label: const Text('Editar'),
                ),

                // Botón ELIMINAR (DELETE)
                TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: colores.error,
                    backgroundColor:
                        colores.error.withOpacity(0.08),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),

                  onPressed: () =>
                      _confirmarEliminar(context),

                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: 18,
                  ),

                  label: const Text('Eliminar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
