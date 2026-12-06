import 'package:flutter_test/flutter_test.dart';
import 'package:projetosdoscara923/models/alimento.dart';
import 'package:projetosdoscara923/models/item_compra.dart';
import 'package:projetosdoscara923/models/mercado.dart';
import 'package:projetosdoscara923/models/receita.dart';
import 'package:projetosdoscara923/provider/alimentos_selecionados_provider.dart';
import 'package:projetosdoscara923/provider/carrinho_compras_provider.dart';
import 'package:projetosdoscara923/provider/mercados_favoritos_provider.dart';
import 'package:projetosdoscara923/provider/receitas_salvas_provider.dart';

void main() {
  test('Dudu - MercadosFavoritosProvider adiciona, verifica e remove', () {
    final provider = MercadosFavoritosProvider();
    final mercado = Mercado(id: 1, nome: 'Mercado Central', endereco: 'Rua A, 10');

    expect(provider.favoritos, isEmpty);
    provider.toggleFavorito(mercado);
    expect(provider.favoritos.length, 1);
    expect(provider.isFavorito(mercado), isTrue);

    provider.toggleFavorito(mercado);
    expect(provider.favoritos, isEmpty);
  });

  test('Kerlom - AlimentosSelecionadosProvider adiciona, verifica e remove', () {
    final provider = AlimentosSelecionadosProvider();
    final alimento = Alimento(id: 1, nome: 'Leite', validade: '10/12/2026', status: 'Perto de vencer');

    expect(provider.selecionados, isEmpty);
    provider.toggleAlimento(alimento);
    expect(provider.selecionados.length, 1);
    expect(provider.isSelecionado(alimento), isTrue);

    provider.removerAlimento(alimento);
    expect(provider.selecionados, isEmpty);
  });

  test('Roy - CarrinhoComprasProvider adiciona, verifica e limpa', () {
    final provider = CarrinhoComprasProvider();
    final item = ItemCompra(id: 1, nome: 'Arroz', quantidade: 2);

    expect(provider.itens, isEmpty);
    provider.adicionarItem(item);
    expect(provider.itens.length, 1);
    expect(provider.estaNoCarrinho(item), isTrue);

    provider.limparCarrinho();
    expect(provider.itens, isEmpty);
  });

  test('Ferreirinha - ReceitasSalvasProvider adiciona, verifica e remove', () {
    final provider = ReceitasSalvasProvider();
    final receita = Receita(
      nome: 'Frango Grelhado',
      categoria: 'Chicken',
      area: 'Brazilian',
      instrucoes: 'Grelhar o frango.',
      imagemUrl: '',
    );

    expect(provider.receitasSalvas, isEmpty);
    provider.toggleReceita(receita);
    expect(provider.receitasSalvas.length, 1);
    expect(provider.isSalva(receita), isTrue);

    provider.toggleReceita(receita);
    expect(provider.receitasSalvas, isEmpty);
  });
}
