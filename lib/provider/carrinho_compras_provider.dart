import 'package:flutter/material.dart';
import '../models/item_compra.dart';

class CarrinhoComprasProvider extends ChangeNotifier {
  final List<ItemCompra> _itens = [];

  List<ItemCompra> get itens => _itens;

  void adicionarItem(ItemCompra item) {
    if (!estaNoCarrinho(item)) {
      _itens.add(item);
      notifyListeners();
    }
  }

  void removerItem(ItemCompra item) {
    _itens.removeWhere((e) => _mesmoItem(e, item));
    notifyListeners();
  }

  void limparCarrinho() {
    _itens.clear();
    notifyListeners();
  }

  bool estaNoCarrinho(ItemCompra item) {
    return _itens.any((e) => _mesmoItem(e, item));
  }

  bool _mesmoItem(ItemCompra a, ItemCompra b) {
    if (a.id != null && b.id != null) {
      return a.id == b.id;
    }
    return a.nome == b.nome;
  }
}
