class ProdutoBarras {
  String nome;
  String marca;
  String imagemUrl;
  String calorias;
  String quantidade;

  ProdutoBarras({
    required this.nome,
    required this.marca,
    required this.imagemUrl,
    required this.calorias,
    required this.quantidade,
  });

  factory ProdutoBarras.fromMap(Map<String, dynamic> map) {
    final produto = map['product'] ?? {};
    final nutriments = produto['nutriments'] ?? {};
    return ProdutoBarras(
      nome: produto['product_name'] ?? 'Produto desconhecido',
      marca: produto['brands'] ?? 'Marca não informada',
      imagemUrl: produto['image_url'] ?? '',
      calorias: nutriments['energy-kcal_100g'] != null
          ? '${nutriments['energy-kcal_100g']} kcal/100g'
          : 'Não informado',
      quantidade: produto['quantity'] ?? 'Não informado',
    );
  }
}
