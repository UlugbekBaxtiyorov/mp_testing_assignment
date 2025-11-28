class User {
  final String id;
  User(this.id);
}

abstract class AuthService {
  Future<User> signIn(String email, String password);
}

class AuthController {
  final AuthService authService;

  AuthController(this.authService);

  Future<String> login(String email, String password) async {
    try {
      final user = await authService.signIn(email, password);
      return 'Welcome ${user.id}';
    } catch (e) {
      return 'Login failed';
    }
  }
}
