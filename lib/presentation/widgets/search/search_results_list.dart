import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/widgets/filmeo_loader.dart';
import 'package:filmeo/presentation/widgets/search/movie_search_item.dart';
import 'package:flutter/material.dart';

class SearchResultsList extends StatefulWidget {
  const SearchResultsList({
    required this.movies,
    required this.query,
    required this.hasNextPage,
    required this.isLoadingMore,
    required this.totalResults,
    this.onLoadMore,
    super.key,
  });

  final List<Movie> movies;
  final String query;
  final bool hasNextPage;
  final bool isLoadingMore;
  final int totalResults;
  final VoidCallback? onLoadMore;

  @override
  State<SearchResultsList> createState() => _SearchResultsListState();
}

class _SearchResultsListState extends State<SearchResultsList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
      if (widget.hasNextPage && !widget.isLoadingMore && widget.onLoadMore != null) {
        widget.onLoadMore!();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      itemCount: widget.movies.length + (widget.hasNextPage ? 1 : 0),
      separatorBuilder: (context, index) => const SizedBox(height: 16.0),
      itemBuilder: (context, index) {
        if (index >= widget.movies.length) {
          // Loading indicator for next page
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 32.0),
            alignment: Alignment.center,
            child: widget.isLoadingMore ? const FilmeoLoader() : const SizedBox.shrink(),
          );
        }

        final movie = widget.movies[index];
        return MovieSearchItem(movie: movie);
      },
    );
  }
}
