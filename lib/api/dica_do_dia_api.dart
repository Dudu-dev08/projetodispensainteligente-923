import 'package:dio/dio.dart';
import 'package:projetosdoscara923/models/dica_do_dia.dart';

/// API pública Advice Slip — retorna conselhos/dicas aleatórias.

class DicaDoDiaApi {
  final dio = Dio();
  final baseUrl = 'https://api.adviceslip.com';


  Future<DicaDoDia?> buscarDicaAleatoria() async {
    try {
      final response = await dio.get(
        '$baseUrl/advice',
        options: Options(
          headers: {'Accept': 'application/json'},
        ),
      );
      if (response.data != null) {

        if (response.data is String) {
          return null;
        }
        return DicaDoDia.fromMap(response.data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
