import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/item_compra.dart';

class ItemCompraApi {
  final dio = Dio();
  final baseUrl = 'https://my-json-server.typicode.com/Dudu-dev08/FAKEAPIDI';

  Future<List<ItemCompra>> listarItensCompra() async {
    final response = await dio.get('$baseUrl/itens_compra');
    List<ItemCompra> listaItens = [];
    for (var json in response.data) {
      listaItens.add(ItemCompra.fromMap(json));
    }
    return listaItens;
  }
}
