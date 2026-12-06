import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DadosMapaDestino {
  final LatLng posicaoUsuario;
  final LatLng posicaoDestino;
  final double distanciaKm;
  final Set<Marker> markers;

  const DadosMapaDestino({
    required this.posicaoUsuario,
    required this.posicaoDestino,
    required this.distanciaKm,
    required this.markers,
  });
}

class LocalizacaoHelper {
  static Future<Position> obterPosicaoAtual() async {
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

  static Future<LatLng> geocodificarEndereco(
    String endereco, {
    required LatLng fallback,
  }) async {
    try {
      final Geocoding geocoding = Geocoding();
      final locations = await geocoding.locationFromAddress(endereco);
      if (locations.isNotEmpty) {
        return LatLng(locations.first.latitude, locations.first.longitude);
      }
    } catch (_) {
      // Fallback para coordenadas fixas caso o endereço não possa ser geocodificado
    }
    return fallback;
  }

  static Future<DadosMapaDestino> prepararMapaParaDestino({
    required String nomeDestino,
    required String enderecoDestino,
    required LatLng fallbackDestino,
  }) async {
    final Position posicao = await obterPosicaoAtual();
    final LatLng origem = LatLng(posicao.latitude, posicao.longitude);
    final LatLng destino = await geocodificarEndereco(
      enderecoDestino,
      fallback: fallbackDestino,
    );

    final double distanciaMetros = Geolocator.distanceBetween(
      origem.latitude,
      origem.longitude,
      destino.latitude,
      destino.longitude,
    );
    final double distanciaKm = distanciaMetros / 1000;

    final Set<Marker> markers = {
      Marker(
        markerId: const MarkerId('usuario'),
        position: origem,
        infoWindow: const InfoWindow(title: 'Você está aqui!'),
      ),
      Marker(
        markerId: const MarkerId('destino'),
        position: destino,
        infoWindow: InfoWindow(
          title: nomeDestino,
          snippet: 'Distância de ${distanciaKm.toStringAsFixed(2)} km',
        ),
      ),
    };

    return DadosMapaDestino(
      posicaoUsuario: origem,
      posicaoDestino: destino,
      distanciaKm: distanciaKm,
      markers: markers,
    );
  }
}
