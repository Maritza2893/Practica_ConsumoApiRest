
import '../../services/libro_service.dart';
import '../models/libro.dart';

class LibroRepository {
  LibroRepository(this.service);
  final LibroService service;

  // GET: Consultar todos los libros
  Future<List<Libro>> getLibros() async {
    final data = await service.getLibros();
    return data
        .map((e) => Libro.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // POST: Registrar un nuevo libro
  Future<Libro> crear(Libro libro) async {
    final data = await service.crear(libro.toJson());
    return Libro.fromJson(data);
  }

  // PUT: Actualizar un libro existente
  Future<Libro> actualizar(Libro libro) async {
    final data = await service.actualizar(libro.id!, libro.toJson());
    return Libro.fromJson(data);
  }

  // DELETE: Eliminar un libro por su ID
  Future<void> eliminar(int id) async {
    await service.eliminar(id);
  }
}
