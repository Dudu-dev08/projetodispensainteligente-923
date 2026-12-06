import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/alimento.dart';
import '../provider/alimentos_selecionados_provider.dart';

class TelaAlimentosSelecionados extends StatelessWidget {
  const TelaAlimentosSelecionados({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Alimento> selecionados =
        context.watch<AlimentosSelecionadosProvider>().selecionados;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'ALIMENTOS SELECIONADOS',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: selecionados.isEmpty
          ? const Center(
              child: Text(
                'Nenhum alimento selecionado ainda.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: selecionados.length,
              itemBuilder: (context, index) {
                final alimento = selecionados[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1E00C8).withValues(alpha: 0.1),
                      child: const Icon(Icons.kitchen, color: Color(0xFF1E00C8)),
                    ),
                    title: Text(alimento.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${alimento.status} • Validade: ${alimento.validade}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () {
                        context.read<AlimentosSelecionadosProvider>().removerAlimento(alimento);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
