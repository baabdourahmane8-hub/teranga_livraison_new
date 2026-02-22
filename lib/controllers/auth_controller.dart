
import '../services/auth_service.dart';

class AuthController {
  final AuthService _authService = AuthService();

  //  Connexion
  Future<void> login(String email, String password) async {
    await _authService.login(email, password);
  }

  // Inscription avec rôle
  Future<void> register(
      String name, String email, String password, String role) async {
    await _authService.register(name, email, password, role);
  }

  //  Déconnexion
  Future<void> logout() async {
    await _authService.logout();
  }
}

