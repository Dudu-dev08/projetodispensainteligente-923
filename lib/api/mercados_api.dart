import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/mercado.dart';

class MercadoApi {
  final dio = Dio();
  final baseUrl = 'https://my-json-server.typicode.com/Dudu-dev08/FAKEAPIDI';

  Future<List<Mercado>> listarMercados() async {
    final response = await dio.get('$baseUrl/mercados');
    List<Mercado> listaMercados = [];
    for (var json in response.data) {
      listaMercados.add(Mercado.fromMap(json));
    }
    return listaMercados;
  }
}
