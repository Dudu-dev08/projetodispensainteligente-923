import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/usuario.dart';

class UsuarioApi {
  final dio = Dio();
  final baseUrl = 'https://my-json-server.typicode.com/Dudu-dev08/FAKEAPIDI';

  Future<List<Usuario>> listarUsuarios() async {
    final response = await dio.get('$baseUrl/usuarios');
    List<Usuario> listaUsuarios = [];
    for (var json in response.data) {
      listaUsuarios.add(Usuario.fromMap(json));
    }
    return listaUsuarios;
  }
}
