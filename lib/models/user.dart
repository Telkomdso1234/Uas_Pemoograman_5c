class User {
  String username;
  String password;
  String nama;
  String role; // 'admin' atau 'staff'

  User({
    required this.username,
    required this.password,
    required this.nama,
    required this.role,
  });

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'password': password,
      'nama': nama,
      'role': role,
    };
  }

  // Create from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      username: map['username'],
      password: map['password'],
      nama: map['nama'],
      role: map['role'],
    );
  }
}