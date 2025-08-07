import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/movie_details/models/cast_member.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class MovieCastSection extends StatelessWidget {
  const MovieCastSection({
    required this.movieCredits,
    super.key,
  });

  final MovieCredits movieCredits;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    if (movieCredits.cast.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.movie_details_cast,
            style: theme.b4,
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 222,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movieCredits.cast.length,
              itemBuilder: (context, index) {
                final castMember = movieCredits.cast[index];
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == movieCredits.cast.length - 1 ? 24 : 8,
                  ),
                  child: _CastMemberItem(castMember: castMember),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CastMemberItem extends StatelessWidget {
  const _CastMemberItem({
    required this.castMember,
  });

  final CastMember castMember;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          RouteNames.actorDetails,
          pathParameters: {'id': castMember.id.toString()},
        );
      },
      child: SizedBox(
        width: 128,
        child: Column(
          children: [
            // Actor photo
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: 'https://image.tmdb.org/t/p/w500${castMember.profilePath}',
                fit: BoxFit.cover,
                height: 168,
                width: 128,
                placeholder: (context, url) => _PlaceholderPhoto(),
                errorWidget: (context, url, error) => _PlaceholderPhoto(),
              ),
            ),
            const SizedBox(height: 12),
            // Actor info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Column(
                children: [
                  Text(
                    castMember.name,
                    style: theme.b8,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    castMember.character,
                    style: theme.info.copyWith(
                      color: theme.secondaryElements,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderPhoto extends StatelessWidget {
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
