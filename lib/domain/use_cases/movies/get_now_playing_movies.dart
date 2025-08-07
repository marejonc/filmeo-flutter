import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:filmeo/domain/features/movies/movies_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetNowPlayingMovies {
  GetNowPlayingMovies(this._moviesRepository);

  final MoviesRepository _moviesRepository;

  Future<PaginatedMoviesResult> call({
    int page = 1,
    String? region,
  }) async {
    return await _moviesRepository.getNowPlayingMovies(
      page: page,
    );
  }
}
