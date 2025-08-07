import 'package:filmeo/domain/features/account/account_repository.dart';
import 'package:filmeo/domain/features/account/models/watchlist_movies_response.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetWatchlist {
  // The repository is injected via the constructor.
  GetWatchlist(
    this._accountRepository,
    this._authRepository,
  );

  final AccountRepository _accountRepository;
  final AuthRepository _authRepository;

  /// Fetches watchlist movies for a specific account.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<WatchlistMoviesResponse> call({int page = 1}) async {
    final sessionId = await _authRepository.getSessionId();

    return _accountRepository.getWatchlist(
      sessionId ?? '',
      page: page,
    );
  }
}
