import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class MovieSearchItem extends StatelessWidget {
  const MovieSearchItem({required this.movie, super.key});
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return SizedBox(
      height: 112,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 108,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () {
                  context.pushNamed(
                    RouteNames.movieDetails,
                    pathParameters: {'id': movie.id.toString()},
                  );
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // Movie poster
                    _buildMoviePoster(theme),
                    const SizedBox(width: 16),

                    // Movie details
                    Expanded(child: _buildMovieDetails(theme)),
                  ],
                ),
              ),
            ),
          ),

          // Divider line following Figma design
          Container(
            height: 0.75,
            color: theme.divider,
          ),
        ],
      ),
    );
  }

  Widget _buildMoviePoster(AppTheme theme) {
    return SizedBox(
      width: 72,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child:
            movie.posterPath != null && movie.posterPath!.isNotEmpty
                ? CachedNetworkImage(
                  imageUrl: movie.posterPath!,
                  fit: BoxFit.contain,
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
                      (context, url, error) => ColoredBox(
                        color: theme.secondaryBackground,
                        child: Center(
                          child: SvgPicture.asset(
                            Assets.svgs.noCoverMovie,
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),
                )
                : ColoredBox(
                  color: theme.secondaryBackground,
                  child: Center(
                    child: SvgPicture.asset(
                      Assets.svgs.noCoverMovie,
                      width: 40,
                      height: 40,
                    ),
                  ),
                ),
      ),
    );
  }

  Widget _buildMovieDetails(AppTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Title with max 2 lines
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movie.title,
              style: theme.b3,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),

            // Release year
            if (movie.releaseDate.isNotEmpty) ...[
              Text(
                movie.releaseDate.substring(0, 4), // Show year only
                style: theme.info,
              ),
            ],
          ],
        ),

        // Rating with star icon
        if (movie.voteAverage > 0) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.svgs.star16Active,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    theme.typo,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '${movie.voteAverage.toStringAsFixed(1)} (${movie.voteCount})',
                  style: theme.b8,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
