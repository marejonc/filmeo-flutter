import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/domain/features/movie_details/movie_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMovieDetails {
  GetMovieDetails(this._movieDetailsRepository);

  final MovieDetailsRepository _movieDetailsRepository;

  /// Fetches detailed information about a movie by its ID.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<MovieDetails> call(int movieId) async {
    return _movieDetailsRepository.getMovieDetails(movieId);
  }
}
