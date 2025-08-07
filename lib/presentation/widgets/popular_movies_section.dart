import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/pages/home/cubits/popular_movies/popular_movies_state.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/routing/routes.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class PopularMoviesSection extends StatelessWidget {
  const PopularMoviesSection({
    required this.state,
    super.key,
  });
  final PopularMoviesState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context, theme, l10n),
        const SizedBox(height: 16),
        _buildMovieList(theme, l10n),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, AppTheme theme, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.discover_popular,
              style: theme.b4,
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap:
                () => context.push(
                  AppRoutes.categorySearch.replaceAll(
                    ':categoryType',
                    Uri.encodeComponent(CategorySearchType.popular.name),
                  ),
                ),

            child: Text(
              l10n.discover_view_all,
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

  Widget _buildMovieList(AppTheme theme, AppLocalizations l10n) {
    if (state is PopularMoviesLoadingState) {
      return _buildLoadingState(theme);
    }

    if (state is PopularMoviesErrorState) {
      return _buildErrorState(theme, l10n, (state as PopularMoviesErrorState).message);
    }

    if (state is PopularMoviesLoadedState) {
      final movies = (state as PopularMoviesLoadedState).movies;
      if (movies.isEmpty) {
        return _buildEmptyState(theme, l10n);
      }

      return SizedBox(
        height: 186,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 24),
          itemCount: 10,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(
                    RouteNames.movieDetails,
                    pathParameters: {'id': movie.id.toString()},
                  );
                },
                child: _buildHorizontalMovieCard(theme, movie),
              ),
            );
          },
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildHorizontalMovieCard(AppTheme theme, Movie movie) {
    return SizedBox(
      width: 319,
      height: 186,
      child: Stack(
        children: [
          // Movie poster
          Container(
            width: 319,
            height: 186,
            decoration: BoxDecoration(
              color: theme.divider,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child:
                  movie.backdropPath != null && movie.backdropPath!.isNotEmpty
                      ? CachedNetworkImage(
                        imageUrl: movie.backdropPath!,
                        width: 319,
                        height: 186,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => ColoredBox(
                              color: theme.divider,
                              child: Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    theme.primaryColor,
                                  ),
                                ),
                              ),
                            ),
                        errorWidget:
                            (context, url, error) => DecoratedBox(
                              decoration: BoxDecoration(
                                color: theme.secondaryBackground,
                                border: Border.all(
                                  color: theme.typo,
                                  width: 0.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: SvgPicture.asset(
                                Assets.svgs.noCoverMovie,
                                width: 55,
                                height: 55,
                              ),
                            ),
                      )
                      : DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.secondaryBackground,
                          border: Border.all(
                            color: theme.typo,
                            width: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SvgPicture.asset(
                          Assets.svgs.noCoverMovie,
                          width: 55,
                          height: 55,
                        ),
                      ),
            ),
          ),
          // Rating overlay
          Positioned(
            left: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: theme.tag,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    Assets.svgs.star12Filled,
                    width: 12,
                    height: 12,
                    colorFilter: ColorFilter.mode(
                      theme.typo,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: theme.info2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(AppTheme theme) {
    return Container(
      height: 186,
      alignment: Alignment.center,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(theme.primaryColor),
      ),
    );
  }

  Widget _buildErrorState(AppTheme theme, AppLocalizations l10n, String message) {
    return Container(
      height: 186,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: theme.error),
          const SizedBox(height: 8),
          Text(
            l10n.error_failed_to_load_movies,
            style: theme.b2.copyWith(color: theme.error),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppTheme theme, AppLocalizations l10n) {
    return Container(
      height: 186,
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
            l10n.error_no_movies_found,
            style: theme.b2.copyWith(color: theme.secondaryElements),
          ),
        ],
      ),
    );
  }
}
