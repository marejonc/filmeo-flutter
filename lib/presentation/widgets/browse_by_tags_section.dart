import 'package:filmeo/domain/features/movies/models/genre.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type.dart';
import 'package:filmeo/presentation/routing/route_names.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

typedef GenreData = ({String localization, AssetGenImage asset});

class BrowseByTagsSection extends StatelessWidget {
  const BrowseByTagsSection({
    super.key,
    this.tags,
    this.padding,
  });
  final List<String>? tags;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24.0),
          child: Text(
            l10n.discover_browse_by_tags,
            style: theme.b7,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            itemCount: Genre.values.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final tag = Genre.values[index];

              return _TagChip(
                genre: tag,
                theme: theme,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.genre,
    required this.theme,
  });

  final Genre genre;
  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // Get genre data
    final Map<Genre, GenreData> genreMapping = {
      Genre.action: (localization: l10n.tag_action, asset: Assets.emoticons.action),
      Genre.adventure: (localization: l10n.tag_adventure, asset: Assets.emoticons.adventure),
      Genre.animation: (localization: l10n.tag_animation, asset: Assets.emoticons.animation),
      Genre.comedy: (localization: l10n.tag_comedy, asset: Assets.emoticons.comedy),
      Genre.crime: (localization: l10n.tag_crime, asset: Assets.emoticons.crime),
      Genre.documentary: (localization: l10n.tag_documentary, asset: Assets.emoticons.documentary),
      Genre.drama: (localization: l10n.tag_drama, asset: Assets.emoticons.drama),
      Genre.family: (localization: l10n.tag_family, asset: Assets.emoticons.family),
      Genre.fantasy: (localization: l10n.tag_fantasy, asset: Assets.emoticons.fantasy),
      Genre.history: (localization: l10n.tag_history, asset: Assets.emoticons.history),
      Genre.horror: (localization: l10n.tag_horror, asset: Assets.emoticons.horror),
      Genre.music: (localization: l10n.tag_music, asset: Assets.emoticons.music),
      Genre.romance: (localization: l10n.tag_romance, asset: Assets.emoticons.romance),
      Genre.scienceFiction: (
        localization: l10n.tag_science_fiction,
        asset: Assets.emoticons.scienceFiction,
      ),
      Genre.thriller: (localization: l10n.tag_thriller, asset: Assets.emoticons.thriller),
      Genre.tvMovie: (localization: l10n.tag_tv_movie, asset: Assets.emoticons.tvMovie),
      Genre.war: (localization: l10n.tag_war, asset: Assets.emoticons.war),
      Genre.western: (localization: l10n.tag_western, asset: Assets.emoticons.western),
    };

    final genreData = genreMapping[genre];
    if (genreData == null) return const SizedBox.shrink();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap:
            () => context.pushNamed(
              RouteNames.categorySearch,
              pathParameters: {'categoryType': CategorySearchType.tags.name},
              queryParameters: {'genre': genre.name},
            ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: theme.secondaryBackground.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                genreData.localization,
                style: theme.b8,
              ),
              const SizedBox(width: 8),
              genreData.asset.image(
                width: 16,
                height: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
