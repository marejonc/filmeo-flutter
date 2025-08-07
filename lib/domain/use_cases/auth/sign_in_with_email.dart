import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:filmeo/domain/features/auth/models/auth_session.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignInWithEmail {
  SignInWithEmail(this._authRepository);

  final AuthRepository _authRepository;

  Future<AuthSession> call({
    required String email,
    required String password,
  }) async {
    // Step 1: Create a request token
    final requestToken = await _authRepository.createRequestToken();

    if (!requestToken.success) {
      throw Exception('Failed to create request token');
    }

    // Step 2: Validate the token with login credentials
    final isValid = await _authRepository.validateTokenWithLogin(
      username: email,
      password: password,
      requestToken: requestToken.token,
    );

    if (!isValid) {
      throw Exception('Invalid email or password');
    }

    // Step 3: Create a session
    final session = await _authRepository.createSession(requestToken.token);

    if (!session.success) {
      throw Exception('Failed to create session');
    }

    // Step 4: Save the session ID securely
    await _authRepository.saveSessionId(session.sessionId);

    return session;
  }
}
