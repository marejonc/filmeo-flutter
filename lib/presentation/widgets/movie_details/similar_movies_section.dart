import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_card.dart';
import 'package:flutter/material.dart';

class SimilarMoviesSection extends StatelessWidget {
  const SimilarMoviesSection({
    required this.movies,
    super.key,
  });

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    if (movies.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.movie_details_similar_movies,
            style: theme.b4,
          ),
          const SizedBox(height: 16),
          _SimilarMoviesList(movies: movies),
        ],
      ),
    );
  }
}

class _SimilarMoviesList extends StatelessWidget {
  const _SimilarMoviesList({
    required this.movies,
  });

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 168,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: EdgeInsets.only(right: index == movies.length - 1 ? 24 : 8),
            child: MovieCard(movie: movie),
          );
        },
      ),
    );
  }
}
