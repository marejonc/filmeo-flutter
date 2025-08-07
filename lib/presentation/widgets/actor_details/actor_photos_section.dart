import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ActorPhotosSection extends StatelessWidget {
  const ActorPhotosSection({
    required this.photoUrls,
    super.key,
  });

  final List<String> photoUrls;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    if (photoUrls.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.only(left: 24),
          child: Text(
            l10n.actor_details_photos,
            style: theme.h6,
          ),
        ),
        const SizedBox(height: 16),

        // Photos horizontal list
        SizedBox(
          height: 168,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            scrollDirection: Axis.horizontal,
            itemCount: photoUrls.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              return _PhotoItem(photoUrl: photoUrls[index]);
            },
          ),
        ),
      ],
    );
  }
}

class _PhotoItem extends StatelessWidget {
  const _PhotoItem({
    required this.photoUrl,
  });

  final String photoUrl;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Container(
      width: 128,
      height: 168,
      decoration: BoxDecoration(
        color: theme.divider,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: photoUrl,
          width: 128,
          height: 168,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) {
            return _PlaceholderPhoto(theme: theme);
          },
          placeholder: (context, url) {
            return ColoredBox(
              color: theme.secondaryBackground,
              child: Center(
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                  strokeWidth: 2,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PlaceholderPhoto extends StatelessWidget {
  const _PlaceholderPhoto({
    required this.theme,
  });

  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: theme.secondaryBackground,
      child: Center(
        child: SvgPicture.asset(
          Assets.svgs.noPhoto,
          width: 32,
          height: 32,
          colorFilter: ColorFilter.mode(
            theme.secondaryElements,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
