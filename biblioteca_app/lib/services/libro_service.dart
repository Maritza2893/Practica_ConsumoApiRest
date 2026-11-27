
import 'package:dio/dio.dart';

import '../core/constants/api_config.dart';
class LibroService {
  LibroService(this.dio);
  final Dio dio;

  // GET /api/libros -> 200 + lista en JSON
  Future<List<dynamic>> getLibros() async {
    final res = await dio.get(ApiConfig.libros);
    return res.data as List<dynamic>;
  }
  // POST /api/libros -> 201 + libro creado en JSON
  Future<Map<String, dynamic>> crear(
      Map<String, dynamic> body) async {
    final res = await dio.post(ApiConfig.libros, data: body);
    return res.data as Map<String, dynamic>;
  }
  // PUT /api/libros/{id} -> 200 + libro actualizado
  Future<Map<String, dynamic>> actualizar(
      int id, Map<String, dynamic> body) async {
    final ruta = '${ApiConfig.libros}/$id';
    final res = await dio.put(ruta, data: body);
    return res.data as Map<String, dynamic>;
  }
  // DELETE /api/libros/{id} -> 204 sin contenido
  Future<void> eliminar(int id) async {
    final ruta = '${ApiConfig.libros}/$id';
    await dio.delete(ruta);
  }
}
