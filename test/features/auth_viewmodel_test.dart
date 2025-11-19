import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_client/features/user/viewmodel/auth_viewmodel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthViewModel Tests', () {
    test('AuthViewModel should be a singleton', () {
      final instance1 = AuthViewModel.instance;
      final instance2 = AuthViewModel.instance;
      
      expect(instance1, equals(instance2));
    });

    test('User should be null initially', () {
      final authViewModel = AuthViewModel.instance;
      expect(authViewModel.user.value, isNull);
    });

    // Add more specific tests based on your AuthViewModel implementation
    // For example:
    // test('Login with valid credentials should set user', () async {
    //   await authViewModel.login('user@test.com', 'password');
    //   expect(authViewModel.user.value, isNotNull);
    // });
  });
}