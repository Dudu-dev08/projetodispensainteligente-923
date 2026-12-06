import 'package:flutter/material.dart';
import '../models/mercado.dart';

class MercadosFavoritosProvider extends ChangeNotifier {
  final List<Mercado> _favoritos = [];

  List<Mercado> get favoritos => _favoritos;

  void toggleFavorito(Mercado mercado) {
    if (!isFavorito(mercado)) {
      _favoritos.add(mercado);
    } else {
      removerFavorito(mercado);
    }
    notifyListeners();
  }

  void removerFavorito(Mercado mercado) {
    _favoritos.removeWhere((item) => _mesmoMercado(item, mercado));
    notifyListeners();
  }

  bool isFavorito(Mercado mercado) {
    return _favoritos.any((item) => _mesmoMercado(item, mercado));
  }

  bool _mesmoMercado(Mercado a, Mercado b) {
    if (a.id != null && b.id != null) {
      return a.id == b.id;
    }
    return a.nome == b.nome && a.endereco == b.endereco;
  }
}
