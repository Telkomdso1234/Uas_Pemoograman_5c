import '../models/user.dart';

class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Data user dummy (dalam aplikasi real, ini dari database)
  final List<User> _users = [
    User(username: 'admin', password: 'admin123', nama: 'Administrator', role: 'admin'),
    User(username: 'staff', password: 'staff123', nama: 'Staff Gudang', role: 'staff'),
  ];

  User? _currentUser;

  // Getter
  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  // Login
  Future<Map<String, dynamic>> login(String username, String password) async {
    // Simulasi delay network
    await Future.delayed(const Duration(seconds: 1));

    try {
      final user = _users.firstWhere(
        (u) => u.username == username && u.password == password,
      );

      _currentUser = user;
      return {
        'success': true,
        'message': 'Login berhasil',
        'user': user,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Username atau password salah',
      };
    }
  }

  // Logout
  void logout() {
    _currentUser = null;
  }

  // Check role
  bool isAdmin() {
    return _currentUser?.role == 'admin';
  }

  bool isStaff() {
    return _currentUser?.role == 'staff';
  }
}