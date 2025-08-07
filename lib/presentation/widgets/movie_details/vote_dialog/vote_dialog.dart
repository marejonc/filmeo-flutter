import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/cubit/vote_dialog_action.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/cubit/vote_dialog_cubit.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/cubit/vote_dialog_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class VoteDialog extends HookWidget {
  const VoteDialog({
    required this.movieDetails,
    required this.hasExistingRating,
    required this.userRating,
    required this.onRatingSaved,
    super.key,
  });

  final MovieDetails movieDetails;
  final bool hasExistingRating;
  final double userRating;
  final ValueChanged<double>? onRatingSaved;

  @override
  Widget build(BuildContext context) {
    final cubit = useBloc<VoteDialogCubit>();
    final state = useBlocBuilder(cubit);

    useEffect(() {
      cubit.initialize(
        movieId: movieDetails.id,
        userRating: userRating,
        hasExistingRating: hasExistingRating,
      );

      return null;
    }, [cubit]);

    useActionListener(cubit, (action) {
      if (action case VoteDialogActionVoted()) {
        onRatingSaved?.call(action.rating);
        Navigator.of(context).pop();
      }
    });

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: _DialogContent(
        movieDetails: movieDetails,
        state: state,
        cubit: cubit,
      ),
    );
  }
}

class _DialogContent extends StatelessWidget {
  const _DialogContent({
    required this.movieDetails,
    required this.state,
    required this.cubit,
  });

  final MovieDetails movieDetails;
  final VoteDialogState state;
  final VoteDialogCubit cubit;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.ratingsBackground,
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _DialogHeader(),
          const SizedBox(height: 32),
          _DialogBody(
            movieDetails: movieDetails,
            hasExistingRating: state.hasExistingRating,
            userRating: state.userRating,
            isRating: state.isRating,
            onRatingUpdated: cubit.updateRating,
            onToggleRating: cubit.toggleRatingMode,
          ),
          const SizedBox(height: 32),
          _SaveButton(
            isActive: state.canBeSaved,
            onTap: cubit.saveRating,
          ),
        ],
      ),
    );
  }
}

class _DialogHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.movie_details_ratings,
            style: theme.h4,
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: SvgPicture.asset(
            Assets.svgs.close24,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              theme.typo,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }
}

class _DialogBody extends StatelessWidget {
  const _DialogBody({
    required this.movieDetails,
    required this.hasExistingRating,
    required this.userRating,
    required this.isRating,
    required this.onRatingUpdated,
    required this.onToggleRating,
  });

  final MovieDetails movieDetails;
  final bool hasExistingRating;
  final double userRating;
  final bool isRating;

  final ValueChanged<double> onRatingUpdated;
  final VoidCallback onToggleRating;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _RatingSection(
          movieDetails: movieDetails,
          hasExistingRating: hasExistingRating,
          userRating: userRating,
          isRating: isRating,

          onRatingUpdated: onRatingUpdated,
          onToggleRating: onToggleRating,
        ),
        const SizedBox(height: 40),
        _PopularitySection(movieDetails: movieDetails),
      ],
    );
  }
}

class _RatingSection extends StatelessWidget {
  const _RatingSection({
    required this.movieDetails,
    required this.hasExistingRating,
    required this.userRating,
    required this.isRating,

    required this.onRatingUpdated,
    required this.onToggleRating,
  });

  final MovieDetails movieDetails;
  final bool hasExistingRating;
  final double userRating;
  final bool isRating;

  final ValueChanged<double> onRatingUpdated;
  final VoidCallback onToggleRating;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    final rating = movieDetails.voteAverage.toStringAsFixed(1);
    final voteCount = movieDetails.voteCount;

    return Column(
      children: [
        // Current rating display
        Row(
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
              '$rating ($voteCount ${l10n.movie_details_votes})',
              style: theme.b3,
            ),
          ],
        ),
        const SizedBox(height: 24),

        if (isRating) ...[
          // Interactive rating mode - user is currently rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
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
                    '${userRating.toStringAsFixed(1)} (${l10n.movie_details_my_vote})',
                    style: theme.b3,
                  ),
                ],
              ),
              Text(
                l10n.movie_details_change_rate,
                style: theme.smallInfo.copyWith(
                  color: theme.inactiveLink,
                  decoration: TextDecoration.underline,
                  decorationColor: theme.inactiveLink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Interactive star rating
          LayoutBuilder(
            builder: (context, constraints) {
              return _StarRating(
                rating: userRating,
                maxWidth: constraints.maxWidth,
                onRatingChanged: onRatingUpdated,
                isInteractive: true,
              );
            },
          ),
        ] else if (hasExistingRating) ...[
          // Already rated state - showing existing rating with non-interactive stars
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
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
                    '${userRating.toStringAsFixed(1)} (${l10n.movie_details_my_vote})',
                    style: theme.b3,
                  ),
                ],
              ),
              GestureDetector(
                onTap: onToggleRating,
                child: Text(
                  l10n.movie_details_change_rate,
                  style: theme.smallInfo.copyWith(
                    color: theme.activeLink,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.activeLink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Non-interactive star rating display
          LayoutBuilder(
            builder: (context, constraints) {
              return _StarRating(
                rating: userRating,
                maxWidth: constraints.maxWidth,
                onRatingChanged: (_) {}, // No-op callback for non-interactive mode
                isInteractive: false,
              );
            },
          ),
        ] else ...[
          // Default state - rate this movie button
          GestureDetector(
            onTap: onToggleRating,
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.svgs.star16Active,
                  width: 16,
                  height: 16,
                  colorFilter: ColorFilter.mode(
                    theme.activeLink,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  l10n.movie_details_rate_this_movie,
                  style: theme.smallInfo.copyWith(
                    color: theme.activeLink,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.activeLink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PopularitySection extends StatelessWidget {
  const _PopularitySection({
    required this.movieDetails,
  });

  final MovieDetails movieDetails;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    // Calculate popularity display value
    final popularity = movieDetails.popularity.toStringAsFixed(2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              popularity,
              style: theme.b1,
            ),
            Text(
              l10n.movie_details_popularity,
              style: theme.b6.copyWith(color: theme.secondaryElements),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LayoutBuilder(
          builder: (context, constraints) {
            return _PopularityChart(
              popularity: movieDetails.popularity,
              maxWidth: constraints.maxWidth,
            );
          },
        ),
      ],
    );
  }
}

class _PopularityChart extends StatelessWidget {
  const _PopularityChart({
    required this.popularity,
    required this.maxWidth,
  });

  final double popularity;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    final smallBarWidth = maxWidth * 3 / 16;
    final largeBarWidth = maxWidth * 10 / 16;

    return SizedBox(
      height: 12,
      child: Stack(
        children: [
          Container(
            color: theme.typo.withValues(alpha: 0.5),
            width: smallBarWidth,
            margin: EdgeInsets.only(left: largeBarWidth + smallBarWidth),
          ),
          Container(
            color: theme.typo.withValues(alpha: 0.4),
            width: smallBarWidth,
            margin: EdgeInsets.only(left: largeBarWidth),
          ),
          Container(
            color: theme.primaryColor,
            width: largeBarWidth,
          ),
        ],
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton({
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onTap: isActive ? onTap : null,
      child: Text(
        l10n.movie_details_save_changes,
        style: theme.info.copyWith(
          color: isActive ? theme.activeLink : theme.inactiveLink,
          decoration: TextDecoration.underline,
          decorationColor: isActive ? theme.activeLink : theme.inactiveLink,
        ),
      ),
    );
  }
}

class _StarRating extends StatelessWidget {
  const _StarRating({
    required this.rating,
    required this.maxWidth,
    required this.onRatingChanged,
    this.isInteractive = true,
  });

  final double rating;
  final double maxWidth;
  final ValueChanged<double> onRatingChanged;
  final bool isInteractive;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return RatingBar.builder(
      initialRating: rating,
      minRating: 0,
      maxRating: 10,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 10,
      itemSize: 24,
      glow: false,
      unratedColor: isInteractive ? theme.typo : theme.secondaryElements,
      itemPadding: EdgeInsets.symmetric(horizontal: (maxWidth - 240) / 20),
      itemBuilder:
          (context, index) => SvgPicture.asset(
            Assets.svgs.star24Active,
            colorFilter: ColorFilter.mode(
              theme.primaryColor,
              BlendMode.srcIn,
            ),
          ),
      onRatingUpdate: isInteractive ? onRatingChanged : (_) {},
      updateOnDrag: isInteractive,
      ignoreGestures: !isInteractive,
    );
  }
}
