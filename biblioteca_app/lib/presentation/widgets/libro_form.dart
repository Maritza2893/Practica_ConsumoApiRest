
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/libro.dart';

class LibroForm extends StatefulWidget {
  const LibroForm({
    super.key,
    this.inicial,
    required this.textoBoton,
    required this.onGuardar,
  });

  final Libro? inicial;
  final String textoBoton;
  final Future<String?> Function(Libro libro) onGuardar;

  @override
  State<LibroForm> createState() => _LibroFormState();
}

class _LibroFormState extends State<LibroForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titulo;
  late final TextEditingController _autor;
  late final TextEditingController _anio;

  late bool _disponible;
  bool _guardando = false;

  // INICIALIZAR LOS CAMPOS
  @override
  void initState() {
    super.initState();

    final l = widget.inicial;

    _titulo = TextEditingController(
      text: l?.titulo ?? '',
    );

    _autor = TextEditingController(
      text: l?.autor ?? '',
    );

    _anio = TextEditingController(
      text: l != null ? '${l.anio}' : '',
    );

    _disponible = l?.disponible ?? true;
  }

  // LIBERAR LOS CONTROLADORES
  @override
  void dispose() {
    _titulo.dispose();
    _autor.dispose();
    _anio.dispose();
    super.dispose();
  }

  // GUARDAR O ACTUALIZAR EL LIBRO
  Future<void> _guardar() async {
    if (_guardando) return;

    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    setState(() => _guardando = true);

    final base = Libro(
      titulo: _titulo.text.trim(),
      autor: _autor.text.trim(),
      anio: int.parse(_anio.text.trim()),
      disponible: _disponible,
    );

    // Conservar el ID original cuando se edita
    final libro = widget.inicial != null
        ? widget.inicial!.copyWith(
            titulo: base.titulo,
            autor: base.autor,
            anio: base.anio,
            disponible: base.disponible,
          )
        : base;

    final messenger = ScaffoldMessenger.of(context);
    final colores = Theme.of(context).colorScheme;

    final error = await widget.onGuardar(libro);

    if (!mounted) return;

    setState(() => _guardando = false);

    // OPERACIÓN EXITOSA
    if (error == null) {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF28734E),
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: Colors.white,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  widget.inicial == null
                      ? 'Libro registrado correctamente'
                      : 'Libro actualizado correctamente',
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

      context.pop();
    }

    // ERROR EN LA OPERACIÓN
    else {
      messenger.showSnackBar(
        SnackBar(
          backgroundColor: colores.error,
          content: Row(
            children: [
              Icon(
                Icons.error_outline,
                color: colores.onError,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  error,
                  style: TextStyle(
                    color: colores.onError,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final oscuro = tema.brightness == Brightness.dark;

    final colorEstado = _disponible
        ? (oscuro
            ? const Color(0xFFA5D6A7)
            : const Color(0xFF28734E))
        : colores.error;

    return Form(
      key: _formKey,

      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          16, 8, 16, 24,
        ),

        children: [

          // TARJETA DEL FORMULARIO
          Container(
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: colores.surface,
              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: colores.outlineVariant,
              ),
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                // ENCABEZADO DEL FORMULARIO
                Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: colores.primary,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        'Información del libro',
                        style: tema.textTheme.titleLarge
                            ?.copyWith(
                          color: colores.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  'Completa todos los campos solicitados.',
                  style: tema.textTheme.bodySmall
                      ?.copyWith(
                    color: colores.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 24),

                // CAMPO TÍTULO
                Text(
                  'Título del libro',
                  style: tema.textTheme.titleMedium,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _titulo,
                  enabled: !_guardando,
                  textCapitalization:
                      TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,

                  decoration: const InputDecoration(
                    hintText: 'Escribe el título del libro',
                    prefixIcon: Icon(
                      Icons.menu_book_rounded,
                    ),
                  ),

                  validator: (v) =>
                      (v == null || v.trim().isEmpty)
                          ? 'Escribe el título'
                          : null,
                ),

                const SizedBox(height: 20),

                // CAMPO AUTOR
                Text(
                  'Autor',
                  style: tema.textTheme.titleMedium,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _autor,
                  enabled: !_guardando,
                  textCapitalization:
                      TextCapitalization.words,
                  textInputAction: TextInputAction.next,

                  decoration: const InputDecoration(
                    hintText: 'Nombre del autor',
                    prefixIcon: Icon(
                      Icons.person_outline_rounded,
                    ),
                  ),

                  validator: (v) =>
                      (v == null || v.trim().isEmpty)
                          ? 'Escribe el autor'
                          : null,
                ),

                const SizedBox(height: 20),

                // CAMPO AÑO
                Text(
                  'Año de publicación',
                  style: tema.textTheme.titleMedium,
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _anio,
                  enabled: !_guardando,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,

                  decoration: const InputDecoration(
                    hintText: 'Ej. 2026',
                    prefixIcon: Icon(
                      Icons.calendar_today_outlined,
                    ),
                  ),

                  validator: (v) =>
                      int.tryParse(v?.trim() ?? '') == null
                          ? 'Escribe un año válido'
                          : null,
                ),

                const SizedBox(height: 24),

                Divider(
                  color: colores.outlineVariant,
                ),

                const SizedBox(height: 16),

                // DISPONIBILIDAD DEL LIBRO
                Text(
                  'Disponibilidad',
                  style: tema.textTheme.titleMedium,
                ),

                const SizedBox(height: 12),

                Container(
                  decoration: BoxDecoration(
                    color: colorEstado.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: SwitchListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),

                    secondary: Icon(
                      _disponible
                          ? Icons.check_circle_outline
                          : Icons.access_time_rounded,
                      color: colorEstado,
                      size: 28,
                    ),

                    title: Text(
                      _disponible
                          ? 'Disponible'
                          : 'No disponible',
                      style: TextStyle(
                        color: colorEstado,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    subtitle: Text(
                      _disponible
                          ? 'Disponible para préstamo'
                          : 'No disponible para préstamo',
                    ),

                    value: _disponible,

                    onChanged: _guardando
                        ? null
                        : (v) => setState(
                              () => _disponible = v,
                            ),
                  ),
                ),

                const SizedBox(height: 28),

                // BOTÓN GUARDAR
                SizedBox(
                  width: double.infinity,

                  child: FilledButton.icon(
                    onPressed:
                        _guardando ? null : _guardar,

                    icon: _guardando
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colores.onSurfaceVariant,
                            ),
                          )
                        : const Icon(
                            Icons.save_outlined,
                          ),

                    label: Text(
                      _guardando
                          ? 'Guardando...'
                          : widget.textoBoton,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // BOTÓN CANCELAR
                SizedBox(
                  width: double.infinity,

                  child: OutlinedButton.icon(
                    onPressed: _guardando
                        ? null
                        : () => context.pop(),

                    icon: const Icon(
                      Icons.close_rounded,
                    ),

                    label: const Text('Cancelar'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
