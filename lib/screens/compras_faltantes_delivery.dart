import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'carrinho_delivery.dart';
import 'mapa_destino_page.dart';
import 'mercados_disponiveis.dart';
import '../api/itens_compra_api.dart';
import '../models/item_compra.dart';
import '../provider/carrinho_compras_provider.dart';
import '../utils/localizacao_helper.dart';

class TelaComprasFaltantesDelivery extends StatefulWidget {
  const TelaComprasFaltantesDelivery({Key? key}) : super(key: key);

  @override
  State<TelaComprasFaltantesDelivery> createState() => _TelaComprasFaltantesDeliveryState();
}

class _TelaComprasFaltantesDeliveryState extends State<TelaComprasFaltantesDelivery> {
  final ItemCompraApi _api = ItemCompraApi();
  late Future<List<ItemCompra>> futureLista;

  @override
  void initState() {
    super.initState();
    futureLista = _api.listarItensCompra();
  }

  Future<void> _abrirMapaEntrega() async {
    const String enderecoDestino = 'Av. Ceci Cunha, Centro, Arapiraca - AL';
    try {
      final dadosMapa = await LocalizacaoHelper.prepararMapaParaDestino(
        nomeDestino: 'Centro de Distribuição Delivery',
        enderecoDestino: enderecoDestino,
        fallbackDestino: const LatLng(-9.7540, -36.6580),
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaMapaDestino(
            tituloTela: 'ROTA DE ENTREGA',
            nomeDestino: 'Centro de Distribuição Delivery',
            enderecoDestino: enderecoDestino,
            descricaoDestino: 'Base de saída dos entregadores para sua despensa.',
            dadosMapa: dadosMapa,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalCarrinho = context.watch<CarrinhoComprasProvider>().itens.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          children: const [
            Text('DESPENSA INTELIGENTE', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text('DELIVERY \uD83D\uDEF5', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Mapa de Entrega',
            onPressed: _abrirMapaEntrega,
            icon: const Icon(Icons.map_outlined, color: Colors.white),
          ),
          IconButton(
            tooltip: 'Carrinho Delivery',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaCarrinhoDelivery()),
              );
            },
            icon: Badge(
              isLabelVisible: totalCarrinho > 0,
              label: Text('$totalCarrinho'),
              child: const Icon(Icons.shopping_cart, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF1E00C8),
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.notifications_active, color: Colors.redAccent),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Produtos Acabando!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('Compre agora os itens que estão em falta na sua despensa.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('ITENS FALTANTES PARA COMPRAR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black54)),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<ItemCompra>>(
              future: futureLista,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final listaItens = snapshot.requireData;
                if (listaItens.isEmpty) {
                  return const Center(child: Text("Nenhum item na lista de compras."));
                }
                return ListView.builder(
                  itemCount: listaItens.length,
                  itemBuilder: (context, index) {
                    final item = listaItens[index];
                    // Simula dados visuais para manter a estética
                    return _WidgetItemDelivery(
                      item: item,
                      preco: 'Qtd: ${item.quantidade}',
                      status: 'URGENTE',
                      corStatus: Colors.red,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.amber,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const TelaMercadosDisponiveis()));
        },
        icon: const Icon(Icons.store, color: Colors.black87),
        label: const Text('Ver Mercados', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _WidgetItemDelivery extends StatelessWidget {
  final ItemCompra item;
  final String preco;
  final String status;
  final Color corStatus;

  const _WidgetItemDelivery({
    required this.item,
    required this.preco,
    required this.status,
    required this.corStatus,
  });

  @override
  Widget build(BuildContext context) {
    final noCarrinho = context.watch<CarrinhoComprasProvider>().estaNoCarrinho(item);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade200,
            radius: 16,
            child: const Icon(Icons.shopping_cart, size: 16, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(preco, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: corStatus.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(status, style: TextStyle(color: corStatus, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: noCarrinho ? Colors.green : const Color(0xFF1E00C8),
              minimumSize: const Size(60, 30),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () {
              final provider = context.read<CarrinhoComprasProvider>();
              if (noCarrinho) {
                provider.removerItem(item);
              } else {
                provider.adicionarItem(item);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    noCarrinho
                        ? '${item.nome} removido do carrinho!'
                        : '${item.nome} adicionado ao carrinho!',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Text(
              noCarrinho ? 'NO CARRINHO' : 'COMPRAR',
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          )
        ],
      ),
    );
  }
}