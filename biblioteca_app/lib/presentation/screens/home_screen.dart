
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../controllers/libro_controller.dart';
import '../widgets/libro_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<LibroController>();
    final tema = Theme.of(context);
    final colores = tema.colorScheme;

    // Contadores de libros
    final total = c.items.length;

    final disponibles = c.items
        .where((libro) => libro.disponible)
        .length;

    final noDisponibles = total - disponibles;

    Widget cuerpo;

    // ESTADO DE CARGA
    if (c.loading) {
      cuerpo = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Cargando libros...',
              style: tema.textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    // ESTADO DE ERROR
    else if (c.error != null) {
      cuerpo = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colores.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.wifi_off_rounded,
                  size: 48,
                  color: colores.error,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Error de conexión',
                style: tema.textTheme.headlineMedium,
              ),

              const SizedBox(height: 12),

              Text(
                c.error!,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              FilledButton.icon(
                onPressed: c.cargar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    // CATÁLOGO DE LIBROS
    else {
      cuerpo = RefreshIndicator(
        onRefresh: c.cargar,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            16, 20, 16, 100,
          ),
          children: [

            // ENCABEZADO DE BIENVENIDA
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colores.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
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
                          'Consulta y administra tu colección de libros.',
                          style: TextStyle(
                            fontSize: 14,
                            color: colores.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  Icon(
                    Icons.auto_stories_rounded,
                    size: 52,
                    color: colores.onPrimary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CONTADORES DE LIBROS
            Row(
              children: [
                Expanded(
                  child: _tarjetaEstadistica(
                    context,
                    titulo: 'Total',
                    cantidad: total,
                    icono: Icons.library_books_rounded,
                    color: colores.primary,
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _tarjetaEstadistica(
                    context,
                    titulo: 'Disponibles',
                    cantidad: disponibles,
                    icono: Icons.check_circle_outline,
                    color: tema.brightness == Brightness.dark
                        ? Colors.green.shade300
                        : Colors.green.shade800,
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _tarjetaEstadistica(
                    context,
                    titulo: 'No disponibles',
                    cantidad: noDisponibles,
                    icono: Icons.book_outlined,
                    color: colores.error,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // TÍTULO DEL CATÁLOGO
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Catálogo de libros',
                    style: tema.textTheme.titleLarge,
                  ),
                ),

                Text(
                  '$total libros',
                  style: TextStyle(
                    color: colores.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // CATÁLOGO VACÍO
            if (c.items.isEmpty)
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: colores.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      size: 64,
                      color: colores.primary,
                    ),

                    const SizedBox(height: 16),

                    Text(
                      'No hay libros registrados',
                      textAlign: TextAlign.center,
                      style: tema.textTheme.titleMedium,
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Agrega un libro para comenzar tu colección.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    FilledButton.icon(
                      onPressed: () =>
                          context.push('/nuevo'),
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar libro'),
                    ),
                  ],
                ),
              )

            // LISTA DE LIBROS
            else
              ...c.items.map(
                (libro) => Padding(
                  padding: const EdgeInsets.only(
                    bottom: 12,
                  ),
                  child: Card(
                    color: colores.surface,
                    elevation: 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: LibroTile(libro: libro),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Biblioteca ITT'),

        leading: const Icon(
          Icons.local_library_rounded,
          color: Colors.white,
        ),

        actions: [
          IconButton(
            tooltip: 'Recargar catálogo (GET)',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: c.loading ? null : c.cargar,
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 900,
          ),
          child: cuerpo,
        ),
      ),

      // BOTÓN PARA REGISTRAR LIBROS
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/nuevo'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nuevo libro'),
      ),
    );
  }

  // WIDGET PARA LOS CONTADORES
  Widget _tarjetaEstadistica(
    BuildContext context, {
    required String titulo,
    required int cantidad,
    required IconData icono,
    required Color color,
  }) {
    final colores = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: colores.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            icono,
            size: 26,
            color: color,
          ),

          const SizedBox(height: 8),

          Text(
            '$cantidad',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: colores.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
