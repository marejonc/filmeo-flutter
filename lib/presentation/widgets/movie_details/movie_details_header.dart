import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MovieDetailsHeader extends StatelessWidget {
  const MovieDetailsHeader({
    required this.movieDetails,
    required this.isFavorite,
    required this.isInWatchlist,
    required this.onFavoriteToggle,
    required this.onWatchlistToggle,
    super.key,
  });

  final MovieDetails movieDetails;
  final bool isFavorite;
  final bool isInWatchlist;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onWatchlistToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return SizedBox(
      height: 451,
      width: double.infinity,
      child: Stack(
        children: [
          // Movie backdrop/poster image
          Positioned.fill(
            child: _MovieImage(movieDetails: movieDetails),
          ),

          // Dark overlay gradient at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _GradientOverlay(theme: theme),
          ),

          // Action buttons (Watchlist and Favorite)
          Positioned(
            bottom: 24,
            left: 24,
            right: 24,
            child: _ActionButtons(
              theme: theme,
              isFavorite: isFavorite,
              isInWatchlist: isInWatchlist,
              onFavoriteToggle: onFavoriteToggle,
              onWatchlistToggle: onWatchlistToggle,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovieImage extends StatelessWidget {
  const _MovieImage({
    required this.movieDetails,
  });

  final MovieDetails movieDetails;

  @override
  Widget build(BuildContext context) {
    final imageUrl = movieDetails.backdropPath ?? movieDetails.posterPath;
    final theme = Theme.of(context).extension<AppTheme>()!;

    return CachedNetworkImage(
      imageUrl: 'https://image.tmdb.org/t/p/w780$imageUrl',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorWidget: (context, url, error) {
        return const _PlaceholderImage();
      },
      placeholder: (context, url) {
        return ColoredBox(
          color: theme.secondaryBackground,
          child: Center(
            child: CircularProgressIndicator(
              color: theme.white,
            ),
          ),
        );
      },
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return ColoredBox(
      color: theme.secondaryBackground,
      child: Center(
        child: SvgPicture.asset(
          Assets.svgs.noCoverMovie,
          width: 64,
          height: 64,
          colorFilter: ColorFilter.mode(
            theme.secondaryElements,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class _GradientOverlay extends StatelessWidget {
  const _GradientOverlay({
    required this.theme,
  });

  final AppTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            theme.background,
          ],
        ),
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({
    required this.theme,
    required this.isFavorite,
    required this.isInWatchlist,
    required this.onFavoriteToggle,
    required this.onWatchlistToggle,
  });

  final AppTheme theme;
  final bool isFavorite;
  final bool isInWatchlist;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onWatchlistToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(
          theme: theme,
          iconPath: isInWatchlist ? Assets.svgs.add : Assets.svgs.tick,
          isActive: isInWatchlist,
          iconSize: 32,
          onTap: onWatchlistToggle,
        ),
        const SizedBox(width: 16),
        _ActionButton(
          theme: theme,
          iconPath: isFavorite ? Assets.svgs.heartBigFilled : Assets.svgs.heartBigOutline,
          isActive: isFavorite,
          onTap: onFavoriteToggle,
          iconSize: 24,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.theme,
    required this.iconPath,
    required this.isActive,
    required this.iconSize,
    required this.onTap,
  });

  final AppTheme theme;
  final String iconPath;
  final bool isActive;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: theme.tag,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            width: iconSize,
            height: iconSize,
            colorFilter: ColorFilter.mode(
              theme.typo,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
