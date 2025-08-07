import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({required this.query, super.key});
  final String query;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Search state illustration
            SvgPicture.asset(
              Assets.svgs.noResults,
              colorFilter: ColorFilter.mode(
                theme.primaryColor,
                BlendMode.srcIn,
              ),
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),

            // Title
            Text(
              l10n.search_no_results_found,
              style: theme.b6.copyWith(color: theme.secondaryElements),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
