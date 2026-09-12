import 'package:flutter/material.dart';
import 'dicas_da_inteligencia.dart';
import '../api/clima_api.dart';
import '../models/clima.dart';

class TelaInicioPainel extends StatefulWidget {
  const TelaInicioPainel({Key? key}) : super(key: key);

  @override
  State<TelaInicioPainel> createState() => _TelaInicioPainelState();
}

class _TelaInicioPainelState extends State<TelaInicioPainel> {
  final ClimaApi _climaApi = ClimaApi();
  late Future<Clima?> futureClima;

  @override
  void initState() {
    super.initState();
    futureClima = _climaApi.buscarClimaAtual();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('DISPENSA INTELIGENTE', style: TextStyle(fontSize: 20, color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Card de Clima Atual
            FutureBuilder<Clima?>(
              future: futureClima,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container(
                    margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1E00C8), Color(0xFF4A3AFF)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      ),
                    ),
                  );
                }
                if (snapshot.hasError || snapshot.data == null) {
                  return const SizedBox.shrink();
                }
                final clima = snapshot.data!;
                return Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E00C8), Color(0xFF4A3AFF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1E00C8).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        clima.iconeClima,
                        style: const TextStyle(fontSize: 40),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '🌡️ CLIMA ATUAL',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white70,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${clima.temperatura.toStringAsFixed(1)}°C',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              clima.descricaoClima,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            '💨 Vento',
                            style: TextStyle(fontSize: 11, color: Colors.white70),
                          ),
                          Text(
                            '${clima.velocidadeVento.toStringAsFixed(1)} km/h',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _corAlertaClima(clima.temperatura),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _textoAlertaClima(clima.temperatura),
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            // Card de alerta de alimentos
            Container(
              margin: const EdgeInsets.all(16.0),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD54F),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Text(
                  'ALERTA VOCÊ TEM 3\nALIMENTOS PERTOS\nDE VENCER',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'IMPACTO ESSE MÊS',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _construirGraficoBarras(),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E00C8),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaDicasDaInteligencia()),
                );
              },
              icon: const Icon(Icons.auto_awesome, color: Colors.white),
              label: const Text('Sugestões da IA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Color _corAlertaClima(double temperatura) {
    if (temperatura >= 30) return Colors.red;
    if (temperatura >= 25) return Colors.orange;
    if (temperatura >= 15) return Colors.green;
    return Colors.blue;
  }

  String _textoAlertaClima(double temperatura) {
    if (temperatura >= 30) return '⚠️ Cuidado com alimentos!';
    if (temperatura >= 25) return '🔶 Atenção ao armazenamento';
    if (temperatura >= 15) return '✅ Clima ideal';
    return '❄️ Clima frio';
  }

  Widget _construirGraficoBarras() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _construirItemLegenda(Colors.green, 'Consumidos'),
              const SizedBox(width: 16),
              _construirItemLegenda(Colors.redAccent, 'Desperdiçados'),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 200,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.black26),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _construirGrupoBarras('Sem 1', 60, 40),
                _construirGrupoBarras('Sem 2', 80, 20),
                _construirGrupoBarras('Sem 3', 50, 30),
                _construirGrupoBarras('Sem 4', 70, 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirItemLegenda(Color cor, String rotulo) {
    return Row(
      children: [
        Container(width: 12, height: 12, color: cor),
        const SizedBox(width: 4),
        Text(rotulo, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _construirGrupoBarras(String rotulo, int valor1, int valor2) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _construirBarra(Colors.green, valor1.toDouble() * 1.5, valor1),
            const SizedBox(width: 4),
            _construirBarra(Colors.redAccent, valor2.toDouble() * 1.5, valor2),
          ],
        ),
        const SizedBox(height: 8),
        Text(rotulo, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
      ],
    );
  }

  Widget _construirBarra(Color cor, double altura, int valor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(valor.toString(), style: const TextStyle(fontSize: 10, color: Colors.black45)),
        const SizedBox(height: 4),
        Container(
          width: 30,
          height: altura,
          decoration: BoxDecoration(
            color: cor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ),
      ],
    );
  }
}
