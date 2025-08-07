import 'package:filmeo/domain/features/account/account_repository.dart';
import 'package:filmeo/domain/features/account/models/favorite_movies_response.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFavoriteMovies {
  // The repository is injected via the constructor.
  GetFavoriteMovies(
    this._accountRepository,
    this._authRepository,
  );

  final AccountRepository _accountRepository;
  final AuthRepository _authRepository;

  /// Fetches favorite movies for a specific account.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<FavoriteMoviesResponse> call({int page = 1}) async {
    final sessionId = await _authRepository.getSessionId();

    return _accountRepository.getFavoriteMovies(
      sessionId ?? '',
      page: page,
    );
  }
}
