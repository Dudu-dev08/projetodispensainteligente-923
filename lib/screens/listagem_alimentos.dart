import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'alimentos_selecionados.dart';
import 'compras_faltantes_delivery.dart';
import 'mapa_destino_page.dart';
import '../api/alimentos_api.dart';
import '../models/alimento.dart';
import '../provider/alimentos_selecionados_provider.dart';
import '../utils/localizacao_helper.dart';

class TelaListagemAlimentos extends StatefulWidget {
  const TelaListagemAlimentos({Key? key}) : super(key: key);

  @override
  State<TelaListagemAlimentos> createState() => _TelaListagemAlimentosState();
}

class _TelaListagemAlimentosState extends State<TelaListagemAlimentos> {
  final AlimentoApi _api = AlimentoApi();
  late Future<List<Alimento>> futureLista;

  @override
  void initState() {
    super.initState();
    futureLista = _api.listarAlimentos();
  }

  Future<void> _abrirMapaDoacao() async {
    const String enderecoDestino = 'Rua Marechal Floriano Peixoto, Centro, Arapiraca - AL';
    try {
      final dadosMapa = await LocalizacaoHelper.prepararMapaParaDestino(
        nomeDestino: 'Ponto de Doação de Alimentos',
        enderecoDestino: enderecoDestino,
        fallbackDestino: const LatLng(-9.7525, -36.6611),
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaMapaDestino(
            tituloTela: 'PONTO DE DOAÇÃO',
            nomeDestino: 'Ponto de Doação de Alimentos',
            enderecoDestino: enderecoDestino,
            descricaoDestino: 'Doe alimentos próximos do vencimento para evitar desperdício.',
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
    final totalSelecionados =
        context.watch<AlimentosSelecionadosProvider>().selecionados.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('LISTA DE ALIMENTOS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Mapa de Doação',
            onPressed: _abrirMapaDoacao,
            icon: const Icon(Icons.map_outlined, color: Colors.white),
          ),
          IconButton(
            tooltip: 'Alimentos Selecionados',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaAlimentosSelecionados()),
              );
            },
            icon: Badge(
              isLabelVisible: totalSelecionados > 0,
              label: Text('$totalSelecionados'),
              child: const Icon(Icons.checklist, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade400),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  suffixIcon: Icon(Icons.search, color: Colors.black87),
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Alimento>>(
              future: futureLista,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final listaAlimentos = snapshot.requireData;
                if (listaAlimentos.isEmpty) {
                  return const Center(child: Text("Nenhum alimento cadastrado."));
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: listaAlimentos.length,
                  itemBuilder: (context, index) {
                    final alimento = listaAlimentos[index];

                    Color corFundo = const Color(0xFF00C853);
                    Color corTexto = Colors.white;
                    if (alimento.status.toLowerCase() == 'vencido') {
                      corFundo = const Color(0xFFFF3D00);
                    } else if (alimento.status.toLowerCase().contains('perto')) {
                      corFundo = Colors.grey.shade400;
                    }

                    return _construirItemLista(
                      alimento,
                      '${alimento.status}\nVENCE EM ${alimento.validade}',
                      corFundo,
                      corTexto: corTexto,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF1E00C8),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TelaComprasFaltantesDelivery()),
          );
        },
        icon: const Icon(Icons.shopping_cart, color: Colors.white),
        label: const Text('Compras', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _construirItemLista(Alimento alimento, String subtitulo, Color corFundo, {Color corTexto = Colors.white}) {
    final bool selecionado = context.watch<AlimentosSelecionadosProvider>().isSelecionado(alimento);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: corFundo,
        border: Border.all(color: Colors.black87, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(alimento.nome, style: TextStyle(color: corTexto, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      subtitulo,
                      textAlign: TextAlign.right,
                      style: TextStyle(color: corTexto, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () {
                context.read<AlimentosSelecionadosProvider>().toggleAlimento(alimento);
              },
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black26),
                ),
                child: selecionado
                    ? const Icon(Icons.check, size: 18, color: Color(0xFF1E00C8))
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
