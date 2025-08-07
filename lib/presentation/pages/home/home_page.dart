import 'package:filmeo/l10n/localization_utils.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_cubit.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/pages/home/cubits/favorite_movies/favorite_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/now_playing_movies/now_playing_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/popular_movies/popular_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/top_rated_movies/top_rated_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/upcoming_movies/upcoming_movies_cubit.dart';
import 'package:filmeo/presentation/pages/home/cubits/watchlist_movies/watchlist_movies_cubit.dart';
import 'package:filmeo/presentation/routing/routes.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/app_bar/filmeo_app_bar.dart';
import 'package:filmeo/presentation/widgets/browse_by_tags_section.dart';
import 'package:filmeo/presentation/widgets/movies_section.dart';
import 'package:filmeo/presentation/widgets/popular_movies_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    final authCubit = useBloc<AuthCubit>(closeOnDispose: false);

    // Get all cubits
    final popularMoviesCubit = useBloc<PopularMoviesCubit>();
    final nowPlayingCubit = useBloc<NowPlayingMoviesCubit>();
    final upcomingCubit = useBloc<UpcomingMoviesCubit>();
    final topRatedCubit = useBloc<TopRatedMoviesCubit>();
    final favoriteMoviesCubit = useBloc<FavoriteMoviesCubit>();
    final watchlistMoviesCubit = useBloc<WatchlistMoviesCubit>();

    // Fetch movies when the page is first built
    useEffect(() {
      popularMoviesCubit.fetchPopularMovies();
      nowPlayingCubit.fetchNowPlayingMovies();
      upcomingCubit.fetchUpcomingMovies();
      topRatedCubit.fetchTopRatedMovies();
      favoriteMoviesCubit.fetchFavoriteMovies();
      watchlistMoviesCubit.fetchWatchlistMovies();
      return;
    }, []);

    // Get states
    final popularState = useBlocBuilder(popularMoviesCubit);
    final nowPlayingState = useBlocBuilder(nowPlayingCubit);
    final upcomingState = useBlocBuilder(upcomingCubit);
    final topRatedState = useBlocBuilder(topRatedCubit);
    final favoriteState = useBlocBuilder(favoriteMoviesCubit);
    final watchlistState = useBlocBuilder(watchlistMoviesCubit);

    return ColoredBox(
      color: theme.background,
      child: SafeArea(
        child: Scaffold(
          appBar: FilmeoAppBar(
            title: context.l10n.discover_discover,
            onLogout: () => authCubit.signOut(),
            onSearch: () => context.push(AppRoutes.movieSearch),
          ),
          body: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ColoredBox(
                      color: theme.background,
                    ),
                  ),
                  Expanded(
                    child: ColoredBox(
                      color: theme.secondaryBackground,
                    ),
                  ),
                ],
              ),
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Browse by tags section
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24.0),
                      child: BrowseByTagsSection(),
                    ),
                    PopularMoviesSection(state: popularState),
                    const SizedBox(height: 32),
                    MoviesSection(
                      title: context.l10n.discover_favorite,
                      categoryType: CategorySearchType.favorite,
                      state: favoriteState,
                    ),
                    const SizedBox(height: 32),
                    MoviesSection(
                      title: context.l10n.discover_top_rated,
                      categoryType: CategorySearchType.topRated,
                      state: topRatedState,
                    ),
                    const SizedBox(height: 32),
                    MoviesSection(
                      title: context.l10n.discover_now_playing,
                      categoryType: CategorySearchType.nowPlaying,
                      state: nowPlayingState,
                    ),
                    const SizedBox(height: 32),
                    MoviesSection(
                      title: context.l10n.discover_upcoming,
                      categoryType: CategorySearchType.upcoming,
                      state: upcomingState,
                    ),
                    const SizedBox(height: 32),
                    MoviesSection(
                      title: context.l10n.discover_my_watchlist,
                      categoryType: CategorySearchType.watchlist,
                      state: watchlistState,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
