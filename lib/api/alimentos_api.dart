import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/alimento.dart';

class AlimentoApi {
  final dio = Dio();
  final baseUrl = 'https://my-json-server.typicode.com/Dudu-dev08/FAKEAPIDI';

  Future<List<Alimento>> listarAlimentos() async {
    final response = await dio.get('$baseUrl/alimentos');
    List<Alimento> listaAlimentos = [];
    for (var json in response.data) {
      listaAlimentos.add(Alimento.fromMap(json));
    }
    return listaAlimentos;
  }
}
