import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item_compra.dart';
import '../provider/carrinho_compras_provider.dart';

class TelaCarrinhoDelivery extends StatelessWidget {
  const TelaCarrinhoDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    final carrinhoProvider = context.watch<CarrinhoComprasProvider>();
    final List<ItemCompra> itens = carrinhoProvider.itens;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'CARRINHO DELIVERY',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          if (itens.isNotEmpty)
            IconButton(
              tooltip: 'Limpar carrinho',
              icon: const Icon(Icons.delete_sweep, color: Colors.white),
              onPressed: () {
                context.read<CarrinhoComprasProvider>().limparCarrinho();
              },
            ),
        ],
      ),
      body: itens.isEmpty
          ? const Center(
              child: Text(
                'Seu carrinho de compras está vazio.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: itens.length,
              itemBuilder: (context, index) {
                final item = itens[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1E00C8).withValues(alpha: 0.1),
                      child: const Icon(Icons.shopping_cart, color: Color(0xFF1E00C8)),
                    ),
                    title: Text(item.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Quantidade: ${item.quantidade}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                      onPressed: () {
                        context.read<CarrinhoComprasProvider>().removerItem(item);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
