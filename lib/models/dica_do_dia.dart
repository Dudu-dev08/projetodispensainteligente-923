class DicaDoDia {
  int id;
  String conselho;

  DicaDoDia({
    required this.id,
    required this.conselho,
  });

  factory DicaDoDia.fromMap(Map<String, dynamic> map) {
    final slip = map['slip'] ?? map;
    return DicaDoDia(
      id: slip['id'] ?? 0,
      conselho: slip['advice'] ?? '',
    );
  }
}
