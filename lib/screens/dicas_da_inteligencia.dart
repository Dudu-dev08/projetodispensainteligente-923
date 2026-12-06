import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../api/receita_api.dart';
import '../models/receita.dart';
import '../provider/receitas_salvas_provider.dart';
import '../utils/localizacao_helper.dart';
import 'mapa_destino_page.dart';
import 'receitas_salvas.dart';

class TelaDicasDaInteligencia extends StatefulWidget {
  const TelaDicasDaInteligencia({Key? key}) : super(key: key);

  @override
  State<TelaDicasDaInteligencia> createState() => _TelaDicasDaInteligenciaState();
}

class _TelaDicasDaInteligenciaState extends State<TelaDicasDaInteligencia> {
  final ReceitaApi _api = ReceitaApi();
  late Future<List<Receita>> futureReceitas;

  @override
  void initState() {
    super.initState();
    futureReceitas = _api.buscarReceitasPorIngrediente('chicken');
  }

  Future<void> _abrirMapaHortifruti() async {
    const String enderecoDestino = 'Mercado Público Municipal, Arapiraca - AL';
    try {
      final dadosMapa = await LocalizacaoHelper.prepararMapaParaDestino(
        nomeDestino: 'Hortifrúti e Feira Livre',
        enderecoDestino: enderecoDestino,
        fallbackDestino: const LatLng(-9.7510, -36.6595),
      );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaMapaDestino(
            tituloTela: 'HORTIFRÚTIS PRÓXIMOS',
            nomeDestino: 'Hortifrúti e Feira Livre',
            enderecoDestino: enderecoDestino,
            descricaoDestino: 'Encontre ingredientes frescos para suas receitas sugeridas.',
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
    final totalSalvas = context.watch<ReceitasSalvasProvider>().receitasSalvas.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          children: const [
            Text('DESPENSA INTELIGENTE', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text('SUGESTÕES DA IA \uD83E\uDD16', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Hortifrútis Próximos',
            onPressed: _abrirMapaHortifruti,
            icon: const Icon(Icons.map_outlined, color: Colors.white),
          ),
          IconButton(
            tooltip: 'Receitas Salvas',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaReceitasSalvas()),
              );
            },
            icon: Badge(
              isLabelVisible: totalSalvas > 0,
              label: Text('$totalSalvas'),
              child: const Icon(Icons.bookmark, color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF1E00C8), width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.shopping_basket, color: Colors.orange, size: 20),
                        SizedBox(width: 8),
                        Text('INGREDIENTES DISPONÍVEIS', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E00C8))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: const [
                        _ChipIngrediente(rotulo: 'Leite Integral'),
                        _ChipIngrediente(rotulo: 'Arroz'),
                        _ChipIngrediente(rotulo: 'Ovos'),
                        _ChipIngrediente(rotulo: 'Tomate'),
                        _ChipIngrediente(rotulo: 'Frango'),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FutureBuilder<List<Receita>>(
                future: futureReceitas,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(child: CircularProgressIndicator(color: Color(0xFF1E00C8))),
                    );
                  }
                  if (snapshot.hasError) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.red),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Erro ao carregar receitas: ${snapshot.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  final receitas = snapshot.data ?? [];
                  if (receitas.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text('Nenhuma receita encontrada.'),
                    );
                  }
                  return Column(
                    children: receitas.take(5).map((receita) => _construirCardReceita(receita)).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirCardReceita(Receita receita) {
    final salva = context.watch<ReceitasSalvasProvider>().isSalva(receita);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E00C8).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E00C8).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.restaurant, color: Color(0xFF1E00C8)),
              const SizedBox(width: 8),
              const Expanded(
                child: Text('Receita Sugerida!', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E00C8))),
              ),
              IconButton(
                tooltip: salva ? 'Remover dos salvos' : 'Salvar receita',
                onPressed: () {
                  context.read<ReceitasSalvasProvider>().toggleReceita(receita);
                },
                icon: Icon(
                  salva ? Icons.bookmark : Icons.bookmark_border,
                  color: const Color(0xFF1E00C8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (receita.imagemUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                receita.imagemUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 180,
                  color: Colors.grey.shade200,
                  child: const Center(child: Icon(Icons.broken_image, size: 48, color: Colors.grey)),
                ),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            receita.nome,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E00C8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(receita.categoria, style: const TextStyle(color: Colors.white, fontSize: 11)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(receita.area, style: const TextStyle(color: Colors.white, fontSize: 11)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            receita.instrucoes.length > 300
                ? '${receita.instrucoes.substring(0, 300)}...'
                : receita.instrucoes,
            style: const TextStyle(height: 1.5, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class _ChipIngrediente extends StatelessWidget {
  final String rotulo;
  const _ChipIngrediente({Key? key, required this.rotulo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E00C8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(rotulo, style: const TextStyle(color: Colors.white, fontSize: 12)),
    );
  }
}
