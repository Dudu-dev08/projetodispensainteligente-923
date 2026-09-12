import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/fruta_nutricional.dart';

class FrutaNutricionalApi {
  final dio = Dio();
  final baseUrl = 'https://www.fruityvice.com/api/fruit';

  /// Busca informações nutricionais de todas as frutas
  Future<List<FrutaNutricional>> listarFrutas() async {
    final response = await dio.get('$baseUrl/all');
    List<FrutaNutricional> listaFrutas = [];
    for (var json in response.data) {
      listaFrutas.add(FrutaNutricional.fromMap(json));
    }
    return listaFrutas;
  }

  /// Busca informações nutricionais de uma fruta específica
  Future<FrutaNutricional?> buscarFruta(String nome) async {
    final response = await dio.get('$baseUrl/$nome');
    if (response.data != null) {
      return FrutaNutricional.fromMap(response.data);
    }
    return null;
  }
}
