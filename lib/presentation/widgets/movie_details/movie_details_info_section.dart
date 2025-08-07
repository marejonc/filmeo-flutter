import 'package:expandable_text/expandable_text.dart';
import 'package:filmeo/domain/features/languages/language_map.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_genre.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/vote_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class MovieDetailsInfoSection extends StatelessWidget {
  const MovieDetailsInfoSection({
    required this.movieDetails,
    required this.movieCredits,
    required this.userRating,
    required this.hasExistingRating,
    this.onRatingSaved,
    super.key,
  });

  final MovieDetails movieDetails;
  final MovieCredits movieCredits;
  final double userRating;
  final bool hasExistingRating;
  final ValueChanged<double>? onRatingSaved;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Movie title
        Text(
          movieDetails.title,
          style: theme.h4,
        ),
        const SizedBox(height: 8),

        // Movie info row (year, duration, genres)
        _MovieInfoRow(movieDetails: movieDetails),
        const SizedBox(height: 16),

        // Vote button
        _VoteSection(
          movieDetails: movieDetails,
          userRating: userRating,
          hasExistingRating: hasExistingRating,
          onRatingSaved: onRatingSaved,
        ),
        const SizedBox(height: 24),

        // Overview section
        _OverviewSection(movieDetails: movieDetails),
        const SizedBox(height: 48),

        // Information labels
        _InfoLabelsSection(
          movieDetails: movieDetails,
          movieCredits: movieCredits,
        ),
      ],
    );
  }
}

// Private widgets

class _MovieInfoRow extends StatelessWidget {
  const _MovieInfoRow({
    required this.movieDetails,
  });

  final MovieDetails movieDetails;

  @override
  Widget build(BuildContext context) {
    final year = _extractYear(movieDetails.releaseDate);
    final duration = _formatDuration(movieDetails.runtime);
    final genres = _formatGenres(movieDetails.genres);

    return Row(
      children: [
        if (year != null) ...[
          _InfoText(text: year),
          _VerticalDivider(),
        ],
        if (duration.isNotEmpty) ...[
          _InfoText(text: duration),
          _VerticalDivider(),
        ],
        Expanded(
          child: _InfoText(text: genres),
        ),
      ],
    );
  }

  String? _extractYear(String releaseDate) {
    try {
      final date = DateTime.parse(releaseDate);
      return date.year.toString();
    } catch (e) {
      return null;
    }
  }

  String _formatDuration(int? runtime) {
    if (runtime == null || runtime <= 0) return '? mins';

    final hours = runtime ~/ 60;
    final minutes = runtime % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}mins';
    } else {
      return '${minutes}mins';
    }
  }

  String _formatGenres(List<MovieGenre> genres) {
    if (genres.isEmpty) return '';

    return genres.map((genre) => genre.name).join(', ');
  }
}

class _InfoText extends StatelessWidget {
  const _InfoText({
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Text(
      text,
      style: theme.info.copyWith(color: theme.secondaryElements),
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>();

    return Container(
      width: 1,
      height: 16,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: theme?.divider ?? Colors.grey,
    );
  }
}

class _VoteSection extends StatelessWidget {
  const _VoteSection({
    required this.movieDetails,
    required this.userRating,
    required this.hasExistingRating,
    this.onRatingSaved,
  });

  final MovieDetails movieDetails;
  final bool hasExistingRating;
  final double userRating;
  final ValueChanged<double>? onRatingSaved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    final rating = movieDetails.voteAverage.toStringAsFixed(1);
    final voteCount = movieDetails.voteCount;

    return GestureDetector(
      onTap: () {
        showDialog<void>(
          context: context,
          barrierColor: theme.backgroundBlur,
          builder:
              (context) => VoteDialog(
                movieDetails: movieDetails,
                hasExistingRating: hasExistingRating,
                userRating: userRating,
                onRatingSaved: onRatingSaved,
              ),
        );
      },
      child: Container(
        height: 42,
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.tag,
          borderRadius: BorderRadius.circular(4),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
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
      ),
    );
  }
}

class _OverviewSection extends StatelessWidget {
  const _OverviewSection({
    required this.movieDetails,
  });

  final MovieDetails movieDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return ExpandableText(
      movieDetails.overview,
      expandText: l10n.movie_details_more,
      collapseText: l10n.common_less,
      maxLines: 4,
      linkColor: theme.typo,
      style: theme.b5,
      animation: true,
      linkStyle: theme.b5.copyWith(
        decoration: TextDecoration.underline,
        decorationColor: theme.typo,
      ),
      animationDuration: const Duration(milliseconds: 300),
    );
  }
}

class _InfoLabelsSection extends StatelessWidget {
  const _InfoLabelsSection({
    required this.movieDetails,
    required this.movieCredits,
  });

  final MovieDetails movieDetails;
  final MovieCredits movieCredits;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final infoItems = [
      InfoLabelItem(
        label: l10n.movie_details_director,
        value: movieCredits.directors.map((d) => d.name).join(', '),
      ),

      InfoLabelItem(
        label: l10n.movie_details_writers,
        value: movieCredits.writers.map((w) => w.name).join(', '),
      ),

      InfoLabelItem(
        label: l10n.movie_details_production,
        value: movieDetails.productionCountries.map((c) => c.name).join(', '),
      ),

      InfoLabelItem(
        label: l10n.movie_details_distributor,
        value: movieDetails.productionCompanies.map((c) => c.name).join(', '),
      ),
      InfoLabelItem(
        label: l10n.movie_details_release_date,
        value: _formatReleaseDate(movieDetails.releaseDate),
      ),
      InfoLabelItem(
        label: l10n.movie_details_original_language,
        value: languageMap[movieDetails.originalLanguage] ?? '...',
      ),

      InfoLabelItem(
        label: l10n.movie_details_budget,
        value: '${movieDetails.budget} \$',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: infoItems.map((item) => _InfoLabel(item: item)).toList(),
    );
  }

  String _formatReleaseDate(String releaseDate) {
    try {
      final date = DateTime.parse(releaseDate);
      return DateFormat('MMMM d, yyyy').format(date);
    } catch (e) {
      return releaseDate;
    }
  }
}

class _InfoLabel extends StatelessWidget {
  const _InfoLabel({
    required this.item,
  });

  final InfoLabelItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Container(
      padding: const EdgeInsets.only(bottom: 8, top: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: theme.divider,
            width: 0.75,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style: theme.info,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            item.value,
            style: theme.b6.copyWith(color: theme.secondaryElements),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class InfoLabelItem {
  const InfoLabelItem({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}
