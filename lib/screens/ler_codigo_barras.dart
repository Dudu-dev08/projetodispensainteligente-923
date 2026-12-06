import 'package:flutter/material.dart';
import '../api/produto_barras_api.dart';
import '../models/produto_barras.dart';

class TelaLerCodigoBarras extends StatefulWidget {
  const TelaLerCodigoBarras({Key? key}) : super(key: key);

  @override
  State<TelaLerCodigoBarras> createState() => _TelaLerCodigoBarrasState();
}

class _TelaLerCodigoBarrasState extends State<TelaLerCodigoBarras> {
  final ProdutoBarrasApi _api = ProdutoBarrasApi(); //instância da Api
  final TextEditingController _codigoController = TextEditingController(); //abre a caixa de texto manual
  ProdutoBarras? _produto;
  bool _carregando = false;
  String? _erro;

  Future<void> _buscarProduto(String codigo) async {
    if (codigo.isEmpty) return;
    setState(() {  //define os estados das variáveis
      _carregando = true;
      _erro = null;
      _produto = null;
    });
    try {
      final produto = await _api.buscarPorCodigoBarras(codigo); //espera a api buscar o dado
      setState(() {
        _carregando = false;
        if (produto != null) {
          _produto = produto;
        } else {
          _erro = 'Produto não encontrado para o código: $codigo';
        }
      });
    } catch (e) {
      setState(() {
        _carregando = false;
        _erro = 'Erro ao buscar produto: $e';
      });
    }
  }

  void _mostrarDialogoDigitar() {
    _codigoController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Digitar Código de Barras'),
        content: TextField(
          controller: _codigoController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: 'Ex: 7891000315507',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.qr_code),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E00C8)),
            onPressed: () {
              Navigator.pop(context);
              _buscarProduto(_codigoController.text.trim());
            },
            child: const Text('Buscar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _codigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Column(
          children: const [
            Text('DESPENSA INTELIGENTE', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text('SCANNER DE PRODUTO', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Área do scanner visual
            Expanded(
              child: _carregando
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFF1E00C8)))
                  : _produto != null
                      ? _construirResultadoProduto()
                      : _erro != null
                          ? _construirErro()
                          : _construirAreaScanner(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E00C8),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Simula scan com um código real de exemplo
                _buscarProduto('7891000315507');
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_scanner, color: Colors.white),
                  SizedBox(width: 8),
                  Text('ESCANEAR CÓDIGO DE BARRAS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF1E00C8), width: 1.5),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _mostrarDialogoDigitar,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit, color: Color(0xFF1E00C8)),
                  SizedBox(width: 8),
                  Text('DIGITAR MANUALMENTE', style: TextStyle(color: Color(0xFF1E00C8), fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirAreaScanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 200,
                height: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 4, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 2, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 6, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 2, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 4, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 2, height: 40, color: Colors.white70),
                  const SizedBox(width: 4),
                  Container(width: 6, height: 40, color: Colors.white70),
                ],
              )
            ],
          ),
          const SizedBox(height: 20),
          const Text('Aponte a câmera para o código de barras', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _construirResultadoProduto() {
    final produto = _produto!;
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E00C8).withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF1E00C8).withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 24),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'PRODUTO ENCONTRADO',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF1E00C8),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      _produto = null;
                      _erro = null;
                    });
                  },
                ),
              ],
            ),
            const Divider(),
            if (produto.imagemUrl.isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    produto.imagemUrl,
                    height: 120,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 120,
                      width: 120,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            _construirInfoItem('📦 Nome', produto.nome),
            _construirInfoItem('🏷️ Marca', produto.marca),
            _construirInfoItem('🔥 Calorias', produto.calorias),
            _construirInfoItem('📏 Quantidade', produto.quantidade),
          ],
        ),
      ),
    );
  }

  Widget _construirInfoItem(String rotulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              rotulo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF1E00C8),
              ),
            ),
          ),
          Expanded(
            child: Text(
              valor,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirErro() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text(
              _erro ?? 'Erro desconhecido',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 14),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _erro = null;
                  _produto = null;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Tentar novamente'),
            ),
          ],
        ),
      ),
    );
  }
}
