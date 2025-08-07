import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/movie_details/cubit/movie_details_action.dart';
import 'package:filmeo/presentation/pages/movie_details/cubit/movie_details_cubit.dart';
import 'package:filmeo/presentation/pages/movie_details/cubit/movie_details_state.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/common/filmeo_snackbar.dart';
import 'package:filmeo/presentation/widgets/filmeo_loader.dart';
import 'package:filmeo/presentation/widgets/movie_details/movie_cast_section.dart';
import 'package:filmeo/presentation/widgets/movie_details/movie_details_header.dart';
import 'package:filmeo/presentation/widgets/movie_details/movie_details_info_section.dart';
import 'package:filmeo/presentation/widgets/movie_details/similar_movies_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class MovieDetailsPage extends HookWidget {
  const MovieDetailsPage({
    required this.movieId,
    super.key,
  });

  final int movieId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);
    final movieDetailsCubit = useBloc<MovieDetailsCubit>();

    // Load movie details when the widget is first built
    useEffect(() {
      movieDetailsCubit.loadMovieDetails(movieId);
      return null;
    }, [movieId]);

    final state = useBlocBuilder(movieDetailsCubit);

    // Listen for side effects
    useBlocListener(movieDetailsCubit, (cubit, value, context) {
      if (value is MovieDetailsErrorState) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value.message),
            backgroundColor: theme.error,
          ),
        );
      }
    });

    useActionListener(movieDetailsCubit, (action) {
      switch (action) {
        case final MovieDetailsActionFavorite action:
          switch (action) {
            case MovieDetailsActionAddedToFavorites():
              FilmeoSnackbar.show(
                context,
                message: l10n.movie_details_added_to_favorites,
              );

            case MovieDetailsActionRemovedFromFavorites():
              FilmeoSnackbar.show(
                context,
                message: l10n.movie_details_removed_from_favorites,
              );
          }

        case final MovieDetailsActionWatchlist action:
          switch (action) {
            case MovieDetailsActionAddedToWatchlist():
              FilmeoSnackbar.show(
                context,
                message: l10n.movie_details_added_to_watchlist,
              );

            case MovieDetailsActionRemovedFromWatchlist():
              FilmeoSnackbar.show(
                context,
                message: l10n.movie_details_removed_from_watchlist,
              );
          }
      }
    });

    return Scaffold(
      backgroundColor: theme.background,
      body: _buildBody(context, state, theme, l10n, movieDetailsCubit),
    );
  }

  Widget _buildBody(
    BuildContext context,
    MovieDetailsState state,
    AppTheme theme,
    AppLocalizations l10n,
    MovieDetailsCubit movieDetailsCubit,
  ) {
    return switch (state) {
      MovieDetailsInitialState() || MovieDetailsLoadingState() => const Center(
        child: FilmeoLoader(),
      ),
      MovieDetailsLoadedState() => _buildLoadedContent(
        context,
        state,
        theme,
        l10n,
        movieDetailsCubit,
      ),
      MovieDetailsErrorState() => _buildErrorContent(
        context,
        state,
        theme,
        l10n,
      ),
      _ => const Center(child: FilmeoLoader()),
    };
  }

  Widget _buildLoadedContent(
    BuildContext context,
    MovieDetailsLoadedState state,
    AppTheme theme,
    AppLocalizations l10n,
    MovieDetailsCubit movieDetailsCubit,
  ) {
    return CustomScrollView(
      slivers: [
        // Header with movie poster and basic info
        SliverToBoxAdapter(
          child: Stack(
            children: [
              MovieDetailsHeader(
                movieDetails: state.movieDetails,
                isFavorite: state.isFavorite,
                isInWatchlist: state.isInWatchlist,
                onFavoriteToggle: movieDetailsCubit.toggleFavorite,
                onWatchlistToggle: movieDetailsCubit.toggleWatchlist,
              ),
              // Back button positioned absolutely
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 24,
                    left: 24,
                  ),
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: SvgPicture.asset(
                      Assets.svgs.back,
                      width: 32,
                      height: 32,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Content with negative margin to overlap header
        SliverToBoxAdapter(
          child: Transform.translate(
            offset: const Offset(0, -16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  // Movie information section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: MovieDetailsInfoSection(
                      movieDetails: state.movieDetails,
                      movieCredits: state.movieCredits,
                      userRating: state.userRating,
                      hasExistingRating: state.hasUserRating,
                      onRatingSaved: movieDetailsCubit.reloadRating,
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Cast section
                  MovieCastSection(movieCredits: state.movieCredits),

                  const SizedBox(height: 32),

                  // Similar movies section
                  SimilarMoviesSection(movies: state.similarMovies),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorContent(
    BuildContext context,
    MovieDetailsErrorState state,
    AppTheme theme,
    AppLocalizations l10n,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: theme.secondaryElements,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load movie details',
              style: theme.h4.copyWith(color: theme.typo),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              style: theme.b2.copyWith(color: theme.secondaryElements),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
