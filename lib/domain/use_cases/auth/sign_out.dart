import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignOut {
  SignOut(this._authRepository);

  final AuthRepository _authRepository;

  Future<void> call() async {
    await _authRepository.clearSession();
  }
}
