import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/localization_utils.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ActorDetailsHeader extends StatelessWidget {
  const ActorDetailsHeader({
    required this.actor,
    super.key,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return SizedBox(
      height: 510,
      width: double.infinity,
      child: Stack(
        children: [
          // Actor image
          Positioned.fill(
            child: _ActorImage(actor: actor),
          ),

          // Dark overlay gradient at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _GradientOverlay(theme: theme),
          ),

          // Actor name and popularity widgets positioned at bottom
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: _ActorInfo(actor: actor),
          ),
        ],
      ),
    );
  }
}

class _ActorImage extends StatelessWidget {
  const _ActorImage({
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final imageUrl = actor.profilePath ?? '';

    return CachedNetworkImage(
      imageUrl: 'https://image.tmdb.org/t/p/w780$imageUrl',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorWidget: (context, url, error) {
        return const _PlaceholderImage();
      },
      placeholder: (context, url) {
        return const _PlaceholderImage();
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

class _ActorInfo extends StatelessWidget {
  const _ActorInfo({
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Actor name
          _ActorName(
            actor: actor,
          ),

          // Popularity widget
          _PopularityWidget(actor: actor),
        ],
      ),
    );
  }
}

class _ActorName extends StatelessWidget {
  const _ActorName({
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final nameParts = _splitName(actor.name);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // First name
        Text(
          nameParts.firstName,
          style: theme.h2,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // Surname
        if (nameParts.surname.isNotEmpty)
          Text(
            nameParts.surname,
            style: theme.h2,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }

  ({String firstName, String surname}) _splitName(String fullName) {
    final trimmedName = fullName.trim();
    if (trimmedName.isEmpty) {
      return (firstName: '', surname: '');
    }

    final parts = trimmedName.split(' ');
    if (parts.length == 1) {
      return (firstName: parts[0], surname: '');
    }

    final firstName = parts.first;
    final surname = parts.skip(1).join(' ');
    return (firstName: firstName, surname: surname);
  }
}

class _PopularityWidget extends StatelessWidget {
  const _PopularityWidget({
    required this.actor,
  });

  final Actor actor;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    return Padding(
      padding: const EdgeInsets.only(left: 12.0),
      child: SizedBox(
        width: 78,
        height: 70,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const _PopularityDiagram(),
            Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actor.popularity.toStringAsFixed(3),
                    style: theme.b8,
                  ),
                  Text(
                    context.l10n.actor_details_popularity,
                    style: theme.infoRoundedDiagram,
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

class _PopularityDiagram extends StatelessWidget {
  const _PopularityDiagram();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return CustomPaint(
      painter: _PopularityDiagramPainter(
        activeColor: theme.primaryColor,
        inactiveColor: theme.typo.withValues(alpha: 0.4),
        underlayColor: theme.typo.withValues(alpha: 0.5),
      ),
    );
  }
}

class _PopularityDiagramPainter extends CustomPainter {
  const _PopularityDiagramPainter({
    required this.activeColor,
    required this.inactiveColor,
    required this.underlayColor,
  });

  final Color activeColor;
  final Color inactiveColor;
  final Color underlayColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = activeColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 12.0;

    const smallBarArcRatio = 3 / 16;
    const largeBarArcRatio = 10 / 16;

    // Calculate the center and radius based on the size
    final center = Offset(size.width / 2, size.width / 2 + 6.0);
    final radius = size.width / 2;

    // Draw a half circle (semicircle) from 0 to π radians
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi * largeBarArcRatio, // Sweep angle (π radians = half circle)
      false, // Don't use center (creates an arc, not a pie slice)
      paint,
    );

    // Draw a smaller arc for the inactive part
    paint.color = inactiveColor;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * (1 + largeBarArcRatio),
      math.pi * smallBarArcRatio, // Sweep angle for the smaller arc
      false, // Don't use center (creates an arc, not a pie slice)
      paint,
    );

    // Draw the underlay arc
    paint.color = underlayColor;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * (1 + largeBarArcRatio + smallBarArcRatio),
      math.pi * smallBarArcRatio, // Sweep angle for the underlay arc
      false, // Don't use center (creates an arc, not a pie slice)
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
