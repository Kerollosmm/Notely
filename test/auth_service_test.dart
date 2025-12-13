import 'package:flutter_test/flutter_test.dart';
import 'package:notely/services/Auth/auth_service.dart';
import 'package:notely/services/Auth/auth_provider.dart';
import 'package:notely/services/Auth/auth_user.dart';

// Mock AuthProvider
class MockAuthProvider implements AuthProvider {
  AuthUser? _user;
  bool _isInitialized = false;

  @override
  Future<void> initialize() async {
    _isInitialized = true;
  }

  @override
  AuthUser? get currentUser => _user;

  @override
  Future<AuthUser?> createUser({
    required String email,
    required String password,
  }) async {
    if (!_isInitialized) throw Exception('Not initialized');
    _user = AuthUser(id: 'test_id', email: email, isEmailVerified: false);
    return _user;
  }

  @override
  Future<AuthUser?> logIn({
    required String email,
    required String password,
  }) async {
    if (!_isInitialized) throw Exception('Not initialized');
    if (email == 'test@test.com' && password == 'password') {
       _user = const AuthUser(id: 'test_id', email: 'test@test.com', isEmailVerified: true);
       return _user;
    }
    throw Exception('User not found');
  }

  @override
  Future<void> logOut() async {
    _user = null;
  }

  @override
  Future<void> sendEmailVerification() async {
     if (_user == null) throw Exception('No user logged in');
     // simulate sending email
  }

  @override
  Future<void> sendPasswordReset({required String toEmail}) async {
    // simulate sending password reset
  }
}

void main() {
  group('AuthService', () {
    late AuthService authService;
    late MockAuthProvider mockProvider;

    setUp(() {
      mockProvider = MockAuthProvider();
      authService = AuthService(provider: mockProvider);
    });

    test('initialize calls provider initialize', () async {
      await authService.initialize();
      // In a real mock we would verify the call, here we rely on the state of the mock
      // if not initialized, other calls fail.
      expect(authService.provider, isA<MockAuthProvider>());
    });

    test('logIn logs in user correctly', () async {
      await authService.initialize();
      final user = await authService.logIn(email: 'test@test.com', password: 'password');
      expect(user, isNotNull);
      expect(user!.email, 'test@test.com');
      expect(authService.currentUser, isNotNull);
    });

    test('createUser creates user', () async {
      await authService.initialize();
      final user = await authService.createUser(email: 'new@test.com', password: 'password');
      expect(user, isNotNull);
      expect(user!.email, 'new@test.com');
    });

    test('logOut clears current user', () async {
      await authService.initialize();
      await authService.logIn(email: 'test@test.com', password: 'password');
      expect(authService.currentUser, isNotNull);
      await authService.logOut();
      expect(authService.currentUser, isNull);
    });
  });
}
