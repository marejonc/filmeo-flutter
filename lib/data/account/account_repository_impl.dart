import 'package:filmeo/data/account/data_sources/account_remote_data_source.dart';
import 'package:filmeo/domain/features/account/account_repository.dart';
import 'package:filmeo/domain/features/account/models/favorite_movies_response.dart';
import 'package:filmeo/domain/features/account/models/watchlist_movies_response.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AccountRepository)
class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._remoteDataSource, this._authRepository);

  final AccountRemoteDataSource _remoteDataSource;
  final AuthRepository _authRepository;

  @override
  Future<FavoriteMoviesResponse> getFavoriteMovies(
    String accountId, {
    int page = 1,
  }) async {
    final sessionId = await _authRepository.getSessionId();

    final response = await _remoteDataSource.getFavoriteMovies(
      accountId,
      sessionId: sessionId,
      page: page,
    );

    final dto = response.body;
    if (dto == null) {
      return FavoriteMoviesResponse(
        page: page,
        movies: [],
        totalPages: 0,
        totalResults: 0,
      );
    }

    return dto.toDomain();
  }

  @override
  Future<WatchlistMoviesResponse> getWatchlist(
    String accountId, {
    int page = 1,
  }) async {
    final sessionId = await _authRepository.getSessionId();

    final response = await _remoteDataSource.getWatchlistMovies(
      accountId,
      sessionId: sessionId,
      page: page,
    );

    final dto = response.body;
    if (dto == null) {
      return WatchlistMoviesResponse(
        page: page,
        movies: [],
        totalPages: 0,
        totalResults: 0,
      );
    }

    return dto.toDomain();
  }
}
