import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class IsAuthenticated {
  IsAuthenticated(this._authRepository);

  final AuthRepository _authRepository;

  Future<bool> call() async {
    final sessionId = await _authRepository.getSessionId();
    return sessionId != null && sessionId.isNotEmpty;
  }
}
