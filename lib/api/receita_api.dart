import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/receita.dart';

class ReceitaApi {
  final dio = Dio();
  final baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Busca receitas pelo nome do ingrediente (ex: "chicken", "rice", "egg")
  Future<List<Receita>> buscarReceitasPorIngrediente(String ingrediente) async {
    final response = await dio.get('$baseUrl/search.php?s=$ingrediente');
    List<Receita> listaReceitas = [];
    if (response.data['meals'] != null) {
      for (var json in response.data['meals']) {
        listaReceitas.add(Receita.fromMap(json));
      }
    }
    return listaReceitas;
  }

  /// Busca uma receita aleatória
  Future<Receita?> buscarReceitaAleatoria() async {
    final response = await dio.get('$baseUrl/random.php');
    if (response.data['meals'] != null && response.data['meals'].isNotEmpty) {
      return Receita.fromMap(response.data['meals'][0]);
    }
    return null;
  }
}
