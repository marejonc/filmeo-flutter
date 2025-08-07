import 'package:filmeo/domain/features/movies/models/genre.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/localization_utils.dart';
import 'package:filmeo/presentation/pages/actor_details/cubit/known_for/known_for_cubit.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';
import 'package:filmeo/presentation/pages/category_search/cubit/tag_search_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/favorite_movies/favorite_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/now_playing_movies/now_playing_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/popular_movies/popular_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/top_rated_movies/top_rated_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/upcoming_movies/upcoming_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/watchlist_movies/watchlist_movies_cubit.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/filmeo_loader.dart';
import 'package:filmeo/presentation/widgets/search/search_results_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class CategorySearchPage extends HookWidget {
  const CategorySearchPage({
    required this.categoryType,
    this.genreName,
    this.actorId,
    super.key,
  });

  final String categoryType;
  final String? genreName;
  final String? actorId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context).extension<AppTheme>()!;

    final type = CategorySearchType.fromName(categoryType);
    final categoryNameMap = {
      CategorySearchType.popular: l10n.discover_popular,
      CategorySearchType.favorite: l10n.discover_favorite,
      CategorySearchType.topRated: l10n.discover_top_rated,
      CategorySearchType.nowPlaying: l10n.discover_now_playing,
      CategorySearchType.upcoming: l10n.discover_upcoming,
      CategorySearchType.watchlist: l10n.discover_my_watchlist,
      CategorySearchType.knownFor: l10n.actor_details_known_for,
      CategorySearchType.tags: genreName ?? '',
      CategorySearchType.none: '',
    };

    final categoryName = categoryNameMap[type] ?? '';

    switch (type) {
      case CategorySearchType.popular:
        final cubit = useBloc<PopularMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchPopularMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMorePopularMovies,
            ),
          ),
        );

      case CategorySearchType.favorite:
        final cubit = useBloc<FavoriteMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchFavoriteMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreFavoriteMovies,
            ),
          ),
        );

      case CategorySearchType.topRated:
        final cubit = useBloc<TopRatedMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchTopRatedMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreTopRatedMovies,
            ),
          ),
        );

      case CategorySearchType.nowPlaying:
        final cubit = useBloc<NowPlayingMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchNowPlayingMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreNowPlayingMovies,
            ),
          ),
        );

      case CategorySearchType.upcoming:
        final cubit = useBloc<UpcomingMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchUpcomingMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreUpcomingMovies,
            ),
          ),
        );

      case CategorySearchType.watchlist:
        final cubit = useBloc<WatchlistMoviesCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            cubit.fetchWatchlistMovies();
            return null;
          },
          [cubit],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreWatchlistMovies,
            ),
          ),
        );

      case CategorySearchType.knownFor:
        final cubit = useBloc<KnownForCubit>();
        final state = useBlocBuilder(cubit);

        useEffect(
          () {
            final actorIdInt = int.tryParse(actorId ?? '');
            if (actorIdInt != null) cubit.fetchKnownForMovies(actorIdInt);

            return null;
          },
          [cubit, actorId],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: () {},
            ),
          ),
        );

      case CategorySearchType.tags:
        final cubit = useBloc<TagSearchCubit>();
        final state = useBlocBuilder(cubit);

        final genre = Genre.fromName(genreName ?? '');

        useEffect(
          () {
            if (genre != null) {
              cubit.searchMoviesByGenre(genre: genre);
            }

            return null;
          },
          [cubit, genreName],
        );

        return Scaffold(
          backgroundColor: theme.background,
          body: SafeArea(
            child: _Content(
              categoryName: categoryName,
              state: state,
              loadMore: cubit.loadMoreResults,
            ),
          ),
        );

      case CategorySearchType.none:
        return const Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 32),
            child: FilmeoLoader(),
          ),
        );
    }
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.categoryName,
    required this.state,
    required this.loadMore,
  });

  final String categoryName;
  final CategorySearchTypeState state;
  final VoidCallback loadMore;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Custom header
        _Header(categoryName: categoryName),

        const SizedBox(height: 16),

        // Movie results list
        Expanded(
          child: switch (state) {
            final CategorySearchTypeLoadedState state => _MovieResultsList(
              movies: state.movies,
              categoryName: categoryName,
              hasNextPage: state.hasNextPage,
              isLoadingMore: state.isLoadingMore,
              totalResults: state.totalResults,
              onLoadMore: loadMore,
            ),
            final CategorySearchTypeErrorState state => _ErrorState(
              message: state.message,
            ),
            final _ => const Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 32),
                child: FilmeoLoader(),
              ),
            ),
          },
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.categoryName});

  final String categoryName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Material(
      color: theme.background,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: 60,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Back button
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.of(context).pop(),
                      child: SvgPicture.asset(
                        Assets.svgs.back,
                        width: 32,
                        height: 32,
                        colorFilter: ColorFilter.mode(
                          theme.typo,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Category title
                  Expanded(
                    child: Text(
                      categoryName.capitalizeFirst,
                      style: theme.h4,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // Spacer to balance the layout (same width as back button + spacing)
                  const SizedBox(width: 48),
                ],
              ),
            ),
          ),

          // Divider
          Container(
            height: 0.75,
            color: theme.divider,
          ),
        ],
      ),
    );
  }
}

class _MovieResultsList extends StatelessWidget {
  const _MovieResultsList({
    required this.movies,
    required this.categoryName,
    required this.hasNextPage,
    required this.isLoadingMore,
    required this.totalResults,
    this.onLoadMore,
  });

  final List<Movie> movies;
  final String categoryName;
  final bool hasNextPage;
  final bool isLoadingMore;
  final int totalResults;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return SearchResultsList(
      movies: movies,
      query: categoryName,
      hasNextPage: hasNextPage,
      isLoadingMore: isLoadingMore,
      totalResults: totalResults,
      onLoadMore: onLoadMore,
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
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
              l10n.search_something_went_wrong,
              style: theme.h4.copyWith(color: theme.typo),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.search_please_try_again,
              style: theme.b2.copyWith(color: theme.secondaryElements),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
