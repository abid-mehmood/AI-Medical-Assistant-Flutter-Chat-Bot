class User {
  final String id;
  final String username;
  final String email;
  final String password;
  final String fullName;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.fullName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      password: json['password'],
      fullName: json['fullName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'password': password,
      'fullName': fullName,
    };
  }
}
