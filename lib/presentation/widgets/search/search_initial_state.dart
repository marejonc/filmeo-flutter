import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchInitialState extends StatelessWidget {
  const SearchInitialState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Large search illustration from Figma
          SvgPicture.asset(
            Assets.svgs.searchState,
            colorFilter: ColorFilter.mode(
              theme.primaryColor,
              BlendMode.srcIn,
            ),
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),

          // Text matching Figma design
          Text(
            l10n.search_type_something_to_search,
            style: theme.b6.copyWith(
              color: theme.secondaryElements,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
