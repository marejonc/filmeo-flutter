import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSessionId {
  GetSessionId(this._authRepository);

  final AuthRepository _authRepository;

  Future<String?> call() async {
    return await _authRepository.getSessionId();
  }
}
