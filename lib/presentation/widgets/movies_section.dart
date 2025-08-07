import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/l10n/localization_utils.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';
import 'package:filmeo/presentation/routing/routes.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviesSection extends StatelessWidget {
  const MoviesSection({
    required this.title,
    required this.categoryType,
    required this.state,
    super.key,
  });

  final String title;
  final CategorySearchType categoryType;
  final CategorySearchTypeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context, theme),
        const SizedBox(height: 16),
        _buildMovieList(theme),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, AppTheme theme) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.b4,
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap:
                () => context.push(
                  AppRoutes.categorySearch.replaceAll(
                    ':categoryType',
                    Uri.encodeComponent(categoryType.name),
                  ),
                ),

            child: Text(
              context.l10n.discover_view_all,
              style: theme.info.copyWith(
                color: theme.activeLink,
                decoration: TextDecoration.underline,
                decorationColor: theme.activeLink,
              ),
            ),
          ),

          const SizedBox(width: 24),
        ],
      ),
    );
  }

  Widget _buildMovieList(AppTheme theme) {
    if (state is CategorySearchTypeLoadingState) {
      return _LoadingState(theme: theme);
    }

    if (state case CategorySearchTypeErrorState(:final message)) {
      return _ErrorState(theme: theme, message: message);
    }

    List<Movie> movies = [];
    if (state case CategorySearchTypeLoadedState(movies: final movieList)) {
      movies = movieList;
    }

    if (movies.isEmpty) {
      return _EmptyState(theme: theme);
    }

    return SizedBox(
      height: 168,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 24),
        itemCount: movies.take(10).length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: EdgeInsets.only(right: index == movies.take(10).length - 1 ? 24 : 8),
            child: MovieCard(movie: movie),
          );
        },
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState({required this.theme});

  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      alignment: Alignment.center,
      child: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.theme,
    required this.message,
  });

  final AppTheme theme;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: theme.error),
          const SizedBox(height: 8),
          Text(
            'Failed to load movies',
            style: theme.b2.copyWith(color: theme.error),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.theme});

  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.movie_filter_outlined,
            size: 48,
            color: theme.secondaryElements,
          ),
          const SizedBox(height: 8),
          Text(
            'No movies found',
            style: theme.b2.copyWith(color: theme.secondaryElements),
          ),
        ],
      ),
    );
  }
}
