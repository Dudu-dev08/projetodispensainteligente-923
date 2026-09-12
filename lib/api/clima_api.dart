import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/clima.dart';

class ClimaApi {
  final dio = Dio();
  final baseUrl = 'https://api.open-meteo.com/v1';

  /// Busca o clima atual para São Paulo (padrão)
  Future<Clima?> buscarClimaAtual({
    double latitude = -23.55,
    double longitude = -46.63,
  }) async {
    final response = await dio.get(
      '$baseUrl/forecast?latitude=$latitude&longitude=$longitude&current_weather=true',
    );
    if (response.data != null) {
      return Clima.fromMap(response.data);
    }
    return null;
  }
}
