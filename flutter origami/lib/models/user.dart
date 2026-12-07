class User {
  final int idUtilizador;
  final String email;
  final String nickname;
  final int? avatarId;
  final String? dataCriacao;

  const User({
    required this.idUtilizador,
    required this.email,
    required this.nickname,
    this.avatarId,
    this.dataCriacao,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUtilizador: int.parse(json['id_utilizador'].toString()),
      email: json['email']?.toString() ?? '',
      nickname: json['nickname']?.toString() ?? 'Anónimo',
      avatarId: json['avatar_id'] != null
          ? int.tryParse(json['avatar_id'].toString())
          : null,
      dataCriacao: json['data_criacao']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_utilizador': idUtilizador,
      'email': email,
      'nickname': nickname,
      'avatar_id': avatarId,
      'data_criacao': dataCriacao,
    };
  }
}