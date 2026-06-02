class Token {
  final int id;
  final String token;
  final String name;

  const Token({
    required this.id,
    required this.token,
    required this.name,
  });

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
      id: json['id'] as int,
      token: json['token'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'token': token,
      'name': name,
    };
  }
}
