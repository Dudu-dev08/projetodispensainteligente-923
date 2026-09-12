import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/produto_barras.dart';

class ProdutoBarrasApi {
  final dio = Dio();
  final baseUrl = 'https://world.openfoodfacts.org/api/v0/product';

  /// Busca informações de um produto pelo código de barras
  Future<ProdutoBarras?> buscarPorCodigoBarras(String codigo) async {
    final response = await dio.get('$baseUrl/$codigo.json');
    if (response.data != null && response.data['status'] == 1) {
      return ProdutoBarras.fromMap(response.data);
    }
    return null;
  }
}
