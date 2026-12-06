import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mercado.dart';
import '../provider/mercados_favoritos_provider.dart';

class TelaMercadosFavoritos extends StatefulWidget {
  const TelaMercadosFavoritos({super.key});

  @override
  State<TelaMercadosFavoritos> createState() => _TelaMercadosFavoritosState();
}

class _TelaMercadosFavoritosState extends State<TelaMercadosFavoritos> {
  @override
  Widget build(BuildContext context) {
    final List<Mercado> listaFavoritos = context.watch<MercadosFavoritosProvider>().favoritos;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'MERCADOS FAVORITOS',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: listaFavoritos.isEmpty
          ? const Center(
              child: Text(
                'Nenhum mercado favoritado ainda.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: listaFavoritos.length,
              itemBuilder: (context, index) {
                final mercado = listaFavoritos[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1E00C8).withValues(alpha: 0.1),
                      child: const Icon(Icons.store, color: Color(0xFF1E00C8)),
                    ),
                    title: Text(mercado.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(mercado.endereco, style: const TextStyle(fontSize: 12)),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.pinkAccent),
                      onPressed: () {
                        context.read<MercadosFavoritosProvider>().removerFavorito(mercado);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
