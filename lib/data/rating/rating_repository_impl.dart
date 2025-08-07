import 'package:filmeo/data/rating/data_sources/rating_remote_data_source.dart';
import 'package:filmeo/data/rating/dtos/add_rating_request_dto.dart';
import 'package:filmeo/data/rating/dtos/add_to_favorite_request_dto.dart';
import 'package:filmeo/data/rating/dtos/add_to_watchlist_request_dto.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:filmeo/domain/features/rating/models/movie_account_states.dart';
import 'package:filmeo/domain/features/rating/models/rating_response.dart';
import 'package:filmeo/domain/features/rating/rating_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: RatingRepository)
class RatingRepositoryImpl implements RatingRepository {
  const RatingRepositoryImpl(
    this._remoteDataSource,
    this._authRepository,
  );

  final RatingRemoteDataSource _remoteDataSource;
  final AuthRepository _authRepository;

  @override
  Future<MovieAccountStates> getMovieAccountStates(int movieId) async {
    final sessionId = await _authRepository.getSessionId();

    final response = await _remoteDataSource.getMovieAccountStates(
      movieId,
      sessionId: sessionId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to fetch movie account states for movie ID: $movieId');
    }

    return dto.toDomain();
  }

  @override
  Future<RatingResponse> toggleFavorite({
    required int movieId,
    required bool isFavorite,
  }) async {
    final sessionId = await _authRepository.getSessionId();

    final requestDto = AddToFavoriteRequestDto(
      mediaType: 'movie',
      mediaId: movieId,
      favorite: isFavorite,
    );

    final response = await _remoteDataSource.addToFavorite(
      sessionId ?? '',
      requestDto,
      sessionId: sessionId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to update favorite status for movie ID: $movieId');
    }

    return dto.toDomain();
  }

  @override
  Future<RatingResponse> toggleWatchlist({
    required int movieId,
    required bool isInWatchlist,
  }) async {
    final sessionId = await _authRepository.getSessionId();

    final requestDto = AddToWatchlistRequestDto(
      mediaType: 'movie',
      mediaId: movieId,
      watchlist: isInWatchlist,
    );

    final response = await _remoteDataSource.addToWatchlist(
      sessionId ?? '',
      requestDto,
      sessionId: sessionId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to update watchlist status for movie ID: $movieId');
    }

    return dto.toDomain();
  }

  @override
  Future<RatingResponse> addMovieRating({
    required int movieId,
    required double rating,
  }) async {
    final sessionId = await _authRepository.getSessionId();

    final requestDto = AddRatingRequestDto(
      value: rating,
    );

    final response = await _remoteDataSource.addMovieRating(
      movieId,
      requestDto,
      sessionId: sessionId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to add rating for movie ID: $movieId');
    }

    return RatingResponse(
      statusCode: dto.statusCode,
      statusMessage: dto.statusMessage,
      success: dto.statusCode == 1 || dto.statusCode == 12,
    );
  }
}
