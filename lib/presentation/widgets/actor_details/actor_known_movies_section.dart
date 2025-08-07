import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ActorKnownMoviesSection extends StatelessWidget {
  const ActorKnownMoviesSection({
    required this.movies,
    required this.actorId,
    super.key,
  });

  final List<Movie> movies;
  final int actorId;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    if (movies.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.actor_details_known_for,
                style: theme.h6,
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(
                    RouteNames.categorySearch,
                    pathParameters: {'categoryType': CategorySearchType.knownFor.name},
                    queryParameters: {'actorId': actorId.toString()},
                  );
                },
                child: Text(
                  l10n.actor_details_view_all,
                  style: theme.info.copyWith(
                    color: theme.activeLink,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.activeLink,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Movies horizontal list
        SizedBox(
          height: 168,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              return MovieCard(movie: movies[index]);
            },
          ),
        ),
      ],
    );
  }
}
