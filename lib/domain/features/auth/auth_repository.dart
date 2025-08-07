import 'package:filmeo/domain/features/auth/models/auth_session.dart';
import 'package:filmeo/domain/features/auth/models/request_token.dart';

abstract interface class AuthRepository {
  Future<RequestToken> createRequestToken();
  Future<bool> validateTokenWithLogin({
    required String username,
    required String password,
    required String requestToken,
  });
  Future<AuthSession> createSession(String requestToken);

  // Session management methods
  Future<String?> getSessionId();
  Future<void> saveSessionId(String sessionId);
  Future<void> clearSession();
}
