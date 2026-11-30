import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../controllers/libro_controller.dart';
import '../widgets/libro_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<LibroController>();
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final total = c.items.length;

    Widget _tarjetaEstadistica(
      BuildContext context,
      String titulo,
      int cantidad,
      IconData icono,
    ) {
      final colores = Theme.of(context).colorScheme;

      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 6,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: colores.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: colores.outlineVariant,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icono,
              color: colores.primary,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              '$cantidad',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colores.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      );
    }

    final disponibles = c.items.where((libro) => libro.disponible).length;

    final noDisponibles = total - disponibles;

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.local_library),
        title: const Text('Biblioteca ITT'),
        actions: [
          IconButton(
            tooltip: 'Actualizar catálogo',
            icon: const Icon(Icons.refresh),
            onPressed: () => c.cargar(),
          ),
        ],
      ),
      body: c.loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : c.error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.cloud_off,
                          size: 60,
                          color: colores.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          c.error!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () => c.cargar(),
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 900,
                    ),
                    child: RefreshIndicator(
                      onRefresh: c.cargar,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          20,
                          16,
                          100,
                        ),
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: colores.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.auto_stories,
                                  color: colores.onPrimary,
                                  size: 35,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Explora tu biblioteca',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: colores.onPrimary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Consulta y administra tus libros.',
                                  style: TextStyle(
                                    color: colores.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              Expanded(
                                child: _tarjetaEstadistica(
                                  context,
                                  'Total',
                                  total,
                                  Icons.library_books,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _tarjetaEstadistica(
                                  context,
                                  'Disponibles',
                                  disponibles,
                                  Icons.check_circle_outline,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _tarjetaEstadistica(
                                  context,
                                  'No disponibles',
                                  noDisponibles,
                                  Icons.access_time,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Catálogo de libros',
                            style: tema.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          if (c.items.isEmpty)
                            const Center(
                              child: Text(
                                'No hay libros registrados',
                              ),
                            ),
                          ...c.items.map(
                            (libro) => Padding(
                              padding: const EdgeInsets.only(
                                bottom: 12,
                              ),
                              child: Card(
                                elevation: 0,
                                color: colores.surface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: LibroTile(libro: libro),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/nuevo'),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo libro'),
      ),
    );
  }
}
