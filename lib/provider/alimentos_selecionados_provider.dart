import 'package:flutter/material.dart';
import '../models/alimento.dart';

class AlimentosSelecionadosProvider extends ChangeNotifier {
  final List<Alimento> _selecionados = [];

  List<Alimento> get selecionados => _selecionados;

  void toggleAlimento(Alimento alimento) {
    if (!isSelecionado(alimento)) {
      _selecionados.add(alimento);
    } else {
      removerAlimento(alimento);
    }
    notifyListeners();
  }

  void removerAlimento(Alimento alimento) {
    _selecionados.removeWhere((item) => _mesmoAlimento(item, alimento));
    notifyListeners();
  }

  bool isSelecionado(Alimento alimento) {
    return _selecionados.any((item) => _mesmoAlimento(item, alimento));
  }

  bool _mesmoAlimento(Alimento a, Alimento b) {
    if (a.id != null && b.id != null) {
      return a.id == b.id;
    }
    return a.nome == b.nome && a.validade == b.validade;
  }
}
