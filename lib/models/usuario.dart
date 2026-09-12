class Usuario {
  int? id;
  String email;
  String senha;

  Usuario({this.id, required this.email, required this.senha});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'senha': senha,
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'] != null ? int.tryParse(map['id'].toString()) : null,
      email: map['email'],
      senha: map['senha'],
    );
  }
}
