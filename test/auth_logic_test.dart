import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/auth.dart';

class FakeSuccessAuthService implements AuthService {
  @override
  Future<User> signIn(String email, String password) async {
    return User('123');
  }
}

class FakeFailureAuthService implements AuthService {
  @override
  Future<User> signIn(String email, String password) {
    throw Exception('Invalid credentials');
  }
}

void main() {
  test('successful login returns welcome message', () async {
    final controller = AuthController(FakeSuccessAuthService());

    final message = await controller.login('a@a.com', 'password');

    expect(message, 'Welcome 123');
  });

  test('failed login returns error message', () async {
    final controller = AuthController(FakeFailureAuthService());

    final message = await controller.login('a@a.com', 'wrong');

    expect(message, 'Login failed');
  });
}
