import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    required this.movie,
    super.key,
  });

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          RouteNames.movieDetails,
          pathParameters: {'id': movie.id.toString()},
        );
      },
      child: SizedBox(
        width: 128,
        height: 168,
        child: Stack(
          children: [
            // Movie poster
            Container(
              width: 128,
              height: 168,
              decoration: BoxDecoration(
                color: theme.divider,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: movie.posterPath ?? '',
                  width: 128,
                  height: 168,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => _MoviePlaceholder(),
                  errorWidget: (context, url, error) => _MoviePlaceholder(),
                ),
              ),
            ),
            // Rating overlay
            Positioned(
              left: 4,
              bottom: 4,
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
                      style: theme.info2.copyWith(
                        color: theme.typo,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoviePlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Container(
      color: theme.secondaryBackground,
      alignment: Alignment.center,
      child: SvgPicture.asset(
        Assets.svgs.noPhoto,
        width: 48,
        height: 48,
        colorFilter: ColorFilter.mode(
          theme.secondaryElements,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
