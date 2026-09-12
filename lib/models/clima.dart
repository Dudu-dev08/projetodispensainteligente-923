class Clima {
  double temperatura;
  double velocidadeVento;
  int codigoClima;

  Clima({
    required this.temperatura,
    required this.velocidadeVento,
    required this.codigoClima,
  });

  factory Clima.fromMap(Map<String, dynamic> map) {
    final currentWeather = map['current_weather'] ?? {};
    return Clima(
      temperatura: (currentWeather['temperature'] ?? 0).toDouble(),
      velocidadeVento: (currentWeather['windspeed'] ?? 0).toDouble(),
      codigoClima: currentWeather['weathercode'] ?? 0,
    );
  }

  /// Retorna uma descrição do clima baseada no código WMO
  String get descricaoClima {
    switch (codigoClima) {
      case 0:
        return 'Céu limpo';
      case 1:
        return 'Predominantemente limpo';
      case 2:
        return 'Parcialmente nublado';
      case 3:
        return 'Nublado';
      case 45:
      case 48:
        return 'Neblina';
      case 51:
      case 53:
      case 55:
        return 'Garoa';
      case 61:
      case 63:
      case 65:
        return 'Chuva';
      case 71:
      case 73:
      case 75:
        return 'Neve';
      case 80:
      case 81:
      case 82:
        return 'Pancadas de chuva';
      case 95:
        return 'Tempestade';
      case 96:
      case 99:
        return 'Tempestade com granizo';
      default:
        return 'Indisponível';
    }
  }

  /// Retorna o ícone correspondente ao clima
  String get iconeClima {
    switch (codigoClima) {
      case 0:
        return '☀️';
      case 1:
        return '🌤️';
      case 2:
        return '⛅';
      case 3:
        return '☁️';
      case 45:
      case 48:
        return '🌫️';
      case 51:
      case 53:
      case 55:
        return '🌦️';
      case 61:
      case 63:
      case 65:
        return '🌧️';
      case 71:
      case 73:
      case 75:
        return '❄️';
      case 80:
      case 81:
      case 82:
        return '🌧️';
      case 95:
      case 96:
      case 99:
        return '⛈️';
      default:
        return '🌡️';
    }
  }
}
