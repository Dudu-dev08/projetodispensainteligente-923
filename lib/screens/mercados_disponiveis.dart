import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../api/mercados_api.dart';
import '../models/mercado.dart';
import '../provider/mercados_favoritos_provider.dart';
import 'detalhe_mercado_mapa.dart';
import 'mercados_favoritos.dart';

class TelaMercadosDisponiveis extends StatefulWidget {
  const TelaMercadosDisponiveis({super.key});

  @override
  State<TelaMercadosDisponiveis> createState() => _TelaMercadosDisponiveisState();
}

class _TelaMercadosDisponiveisState extends State<TelaMercadosDisponiveis> {
  final MercadoApi _api = MercadoApi();
  late Future<List<Mercado>> futureLista;

  @override
  void initState() {
    super.initState();
    futureLista = _api.listarMercados();
  }

  @override
  Widget build(BuildContext context) {
    final totalFavoritos = context.watch<MercadosFavoritosProvider>().favoritos.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E00C8),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Column(
          children: [
            Text('DESPENSA INTELIGENTE', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text('MERCADOS DISPONÍVEIS 🛒', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Mercados Favoritos',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaMercadosFavoritos()),
              );
            },
            icon: Badge(
              isLabelVisible: totalFavoritos > 0,
              label: Text('$totalFavoritos'),
              child: const Icon(Icons.favorite, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mercados (Delivery) — toque para ver no mapa',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E00C8)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Mercado>>(
                future: futureLista,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final listaMercados = snapshot.requireData;
                  if (listaMercados.isEmpty) {
                    return const Center(child: Text('Nenhum mercado cadastrado.'));
                  }
                  return ListView.builder(
                    itemCount: listaMercados.length,
                    itemBuilder: (context, index) {
                      final mercado = listaMercados[index];
                      return _CartaoMercado(mercado: mercado);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartaoMercado extends StatelessWidget {
  final Mercado mercado;

  static const LatLng _fallbackLocation = LatLng(-9.745411162105748, -36.631326404465156);

  const _CartaoMercado({required this.mercado});

  Future<Position> _getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('O serviço de localização (GPS) está desativado.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Permissão de localização negada.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Permissão de localização negada permanentemente nas configurações.');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<LatLng> _obterLocalizacaoMercado(String endereco) async {
    try {
      final Geocoding geocoding = Geocoding();
      final locations = await geocoding.locationFromAddress(endereco);
      if (locations.isNotEmpty) {
        return LatLng(locations.first.latitude, locations.first.longitude);
      }
    } catch (_) {
      // Fallback caso o endereço da API não possa ser geocodificado
    }
    return _fallbackLocation;
  }

  Future<void> _abrirMapa(BuildContext context) async {
    try {
      final Position myLocationPosition = await _getCurrentPosition();
      final LatLng myLocation = LatLng(myLocationPosition.latitude, myLocationPosition.longitude);
      final LatLng mercadoLocation = await _obterLocalizacaoMercado(mercado.endereco);

      final double distance = Geolocator.distanceBetween(
        myLocation.latitude,
        myLocation.longitude,
        mercadoLocation.latitude,
        mercadoLocation.longitude,
      );
      final double distanceInKm = distance / 1000;

      final Set<Marker> markers = {
        Marker(
          markerId: const MarkerId('usuario'),
          position: myLocation,
          infoWindow: const InfoWindow(title: 'Você está aqui!'),
        ),
        Marker(
          markerId: const MarkerId('mercado'),
          position: mercadoLocation,
          infoWindow: InfoWindow(
            title: mercado.nome,
            snippet: 'Distância de ${distanceInKm.toStringAsFixed(2)} km',
          ),
        ),
      };

      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaDetalheMercadoMapa(
            mercado: mercado,
            location: myLocation,
            markers: markers,
            distanceInKm: distanceInKm,
          ),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritoProvider = context.watch<MercadosFavoritosProvider>();
    final isFavorito = favoritoProvider.isFavorito(mercado);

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
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                isFavorito ? Icons.favorite : Icons.favorite_border,
                color: isFavorito ? Colors.pinkAccent : Colors.grey,
              ),
              onPressed: () {
                context.read<MercadosFavoritosProvider>().toggleFavorito(mercado);
              },
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
        onTap: () => _abrirMapa(context),
      ),
    );
  }
}
