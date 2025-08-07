import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/search/cubit/movie_search_cubit.dart';
import 'package:filmeo/presentation/pages/search/cubit/movie_search_state.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/filmeo_loader.dart';
import 'package:filmeo/presentation/widgets/search/search_bar_widget.dart';
import 'package:filmeo/presentation/widgets/search/search_empty_state.dart';
import 'package:filmeo/presentation/widgets/search/search_initial_state.dart';
import 'package:filmeo/presentation/widgets/search/search_results_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class MovieSearchPage extends HookWidget {
  const MovieSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);
    final movieSearchCubit = useBloc<MovieSearchCubit>();
    final searchController = useTextEditingController();
    final focusNode = useFocusNode();

    final state = useBlocBuilder(movieSearchCubit);

    // Handle search input changes with debouncing
    useEffect(() {
      void onSearchChanged() {
        final query = searchController.text.trim();
        if (query.isEmpty) {
          movieSearchCubit.clearSearch();
        } else if (query.length >= 2) {
          movieSearchCubit.searchMovies(query: query);
        }
      }

      searchController.addListener(onSearchChanged);
      return () => searchController.removeListener(onSearchChanged);
    }, [searchController, movieSearchCubit]);

    // Listen for errors and show snackbar
    useBlocListener(movieSearchCubit, (cubit, value, context) {
      if (value is MovieSearchErrorState) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.search_failed}: ${value.message}'),
            backgroundColor: theme.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: theme.background,
      resizeToAvoidBottomInset: false,

      body: SafeArea(
        child: Column(
          children: [
            // Search bar section - now with built-in styling following Figma design
            SearchBarWidget(
              controller: searchController,
              focusNode: focusNode,
              onClear: () {
                searchController.clear();
                movieSearchCubit.clearSearch();
              },
              isLoading: state is MovieSearchLoadingState,
            ),

            // Results section
            Expanded(
              child: _buildSearchContent(context, state, theme, l10n, movieSearchCubit),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchContent(
    BuildContext context,
    MovieSearchState state,
    AppTheme theme,
    AppLocalizations l10n,
    MovieSearchCubit movieSearchCubit,
  ) {
    return switch (state) {
      MovieSearchInitialState() => const SearchInitialState(),
      MovieSearchLoadingState() => const Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: EdgeInsets.only(bottom: 32),
          child: FilmeoLoader(),
        ),
      ),
      MovieSearchLoadedState() => SearchResultsList(
        movies: state.movies,
        query: state.query,
        hasNextPage: state.hasNextPage,
        isLoadingMore: state.isLoadingMore,
        totalResults: state.totalResults,
        onLoadMore: movieSearchCubit.loadMoreResults,
      ),
      MovieSearchEmptyState() => SearchEmptyState(query: state.query),
      MovieSearchErrorState() => Center(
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
            ),
            const SizedBox(height: 8),
            Text(
              l10n.search_please_try_again,
              style: theme.b2.copyWith(color: theme.secondaryElements),
            ),
          ],
        ),
      ),
    };
  }
}
