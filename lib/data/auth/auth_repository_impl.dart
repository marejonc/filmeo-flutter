import 'package:filmeo/data/auth/auth_remote_data_source.dart';
import 'package:filmeo/data/auth/dtos/create_session_request_dto.dart';
import 'package:filmeo/data/auth/dtos/validate_token_request_dto.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:filmeo/domain/features/auth/models/auth_session.dart';
import 'package:filmeo/domain/features/auth/models/request_token.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource, this._secureStorage);
  final AuthRemoteDataSource _remoteDataSource;
  final FlutterSecureStorage _secureStorage;

  static const String _sessionIdKey = 'session_id';

  @override
  Future<RequestToken> createRequestToken() async {
    final response = await _remoteDataSource.createRequestToken();
    final dto = response.body!;

    return dto.toDomain();
  }

  @override
  Future<bool> validateTokenWithLogin({
    required String username,
    required String password,
    required String requestToken,
  }) async {
    final dto = ValidateTokenRequestDto(
      username: username,
      password: password,
      requestToken: requestToken,
    );

    final response = await _remoteDataSource.validateTokenWithLogin(dto);
    return response.body?.success ?? false;
  }

  @override
  Future<AuthSession> createSession(String requestToken) async {
    final dto = CreateSessionRequestDto(requestToken: requestToken);
    final response = await _remoteDataSource.createSession(dto);
    final responseDto = response.body!;

    return responseDto.toDomain();
  }

  @override
  Future<String?> getSessionId() async {
    return await _secureStorage.read(key: _sessionIdKey);
  }

  @override
  Future<void> saveSessionId(String sessionId) async {
    await _secureStorage.write(key: _sessionIdKey, value: sessionId);
  }

  @override
  Future<void> clearSession() async {
    await _secureStorage.delete(key: _sessionIdKey);
  }
}
