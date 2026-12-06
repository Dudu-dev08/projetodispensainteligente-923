import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/receita.dart';
import '../provider/receitas_salvas_provider.dart';

class TelaReceitasSalvas extends StatelessWidget {
  const TelaReceitasSalvas({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Receita> receitas = context.watch<ReceitasSalvasProvider>().receitasSalvas;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'RECEITAS SALVAS',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: receitas.isEmpty
          ? const Center(
              child: Text(
                'Nenhuma receita salva ainda.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: receitas.length,
              itemBuilder: (context, index) {
                final receita = receitas[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1E00C8).withValues(alpha: 0.1),
                      child: const Icon(Icons.restaurant, color: Color(0xFF1E00C8)),
                    ),
                    title: Text(receita.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${receita.categoria} • ${receita.area}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_remove, color: Colors.redAccent),
                      onPressed: () {
                        context.read<ReceitasSalvasProvider>().removerReceita(receita);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
