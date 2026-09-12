class Receita {
  String nome;
  String categoria;
  String area;
  String instrucoes;
  String imagemUrl;

  Receita({
    required this.nome,
    required this.categoria,
    required this.area,
    required this.instrucoes,
    required this.imagemUrl,
  });

  factory Receita.fromMap(Map<String, dynamic> map) {
    return Receita(
      nome: map['strMeal'] ?? '',
      categoria: map['strCategory'] ?? '',
      area: map['strArea'] ?? '',
      instrucoes: map['strInstructions'] ?? '',
      imagemUrl: map['strMealThumb'] ?? '',
    );
  }
}
