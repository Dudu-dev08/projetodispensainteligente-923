import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../utils/localizacao_helper.dart';

class TelaMapaDestino extends StatelessWidget {
  final String tituloTela;
  final String nomeDestino;
  final String enderecoDestino;
  final String descricaoDestino;
  final DadosMapaDestino dadosMapa;

  const TelaMapaDestino({
    super.key,
    required this.tituloTela,
    required this.nomeDestino,
    required this.enderecoDestino,
    required this.descricaoDestino,
    required this.dadosMapa,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          tituloTela,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 400,
            child: GoogleMap(
              markers: dadosMapa.markers,
              mapType: MapType.normal,
              myLocationEnabled: true,
              initialCameraPosition: CameraPosition(
                target: dadosMapa.posicaoUsuario,
                zoom: 14,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nomeDestino,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E00C8),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.black54, size: 20),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        enderecoDestino,
                        style: const TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  descricaoDestino,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E00C8).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.directions, color: Color(0xFF1E00C8)),
                      const SizedBox(width: 10),
                      Text(
                        'Distância até você: ${dadosMapa.distanciaKm.toStringAsFixed(2)} km',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E00C8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
