import 'package:expandable_text/expandable_text.dart';
import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/movie_details/movie_details_info_section.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ActorDetailsInfoSection extends StatelessWidget {
  const ActorDetailsInfoSection({
    required this.actor,
    super.key,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Biography section
        if (actor.biography.isNotEmpty) ...[
          _BiographySection(actor: actor),
          const SizedBox(height: 48),
        ],

        // Information labels
        _InfoLabelsSection(actor: actor),
      ],
    );
  }
}

class _BiographySection extends StatelessWidget {
  const _BiographySection({
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return ExpandableText(
      actor.biography,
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
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final infoItems = <InfoLabelItem>[];

    // Date of birth
    if (actor.birthday.isNotEmpty) {
      final dateOfBirth = _formatDate(actor.birthday);
      if (dateOfBirth != null) {
        infoItems.add(
          InfoLabelItem(
            label: l10n.actor_details_date_of_birth,
            value: dateOfBirth,
          ),
        );
      }
    }

    // Place of birth
    if (actor.placeOfBirth.isNotEmpty) {
      infoItems.add(
        InfoLabelItem(
          label: l10n.actor_details_place_of_birth,
          value: actor.placeOfBirth,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: infoItems.map((item) => _InfoLabel(item: item)).toList(),
    );
  }

  String? _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMMM d, yyyy').format(date);
    } catch (e) {
      return null;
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
