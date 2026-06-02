class SystemUser {
  final String userId;
  final String name;
  final String email;
  final String? createdAt;
  final String? updatedAt;

  const SystemUser({
    required this.userId,
    required this.name,
    required this.email,
    this.createdAt,
    this.updatedAt,
  });

  factory SystemUser.fromJson(Map<String, dynamic> json) {
    return SystemUser(
      userId: (json['userId'] ?? json['id'] ?? '') as String,
      name: (json['name'] ?? '') as String,
      email: (json['email'] ?? '') as String,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
