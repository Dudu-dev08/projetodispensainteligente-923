class FrutaNutricional {
  String nome;
  String familia;
  double calorias;
  double acucar;
  double gordura;
  double proteina;
  double carboidratos;

  FrutaNutricional({
    required this.nome,
    required this.familia,
    required this.calorias,
    required this.acucar,
    required this.gordura,
    required this.proteina,
    required this.carboidratos,
  });

  factory FrutaNutricional.fromMap(Map<String, dynamic> map) {
    final nutricao = map['nutritions'] ?? {};
    return FrutaNutricional(
      nome: map['name'] ?? '',
      familia: map['family'] ?? '',
      calorias: (nutricao['calories'] ?? 0).toDouble(),
      acucar: (nutricao['sugar'] ?? 0).toDouble(),
      gordura: (nutricao['fat'] ?? 0).toDouble(),
      proteina: (nutricao['protein'] ?? 0).toDouble(),
      carboidratos: (nutricao['carbohydrates'] ?? 0).toDouble(),
    );
  }
}
