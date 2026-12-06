import 'package:flutter/material.dart';
import '../models/receita.dart';

class ReceitasSalvasProvider extends ChangeNotifier {
  final List<Receita> _receitasSalvas = [];

  List<Receita> get receitasSalvas => _receitasSalvas;

  void toggleReceita(Receita receita) {
    if (!isSalva(receita)) {
      _receitasSalvas.add(receita);
    } else {
      removerReceita(receita);
    }
    notifyListeners();
  }

  void removerReceita(Receita receita) {
    _receitasSalvas.removeWhere((item) => item.nome == receita.nome);
    notifyListeners();
  }

  bool isSalva(Receita receita) {
    return _receitasSalvas.any((item) => item.nome == receita.nome);
  }
}
