import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/app_localizations.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchBarWidget extends HookWidget {
  const SearchBarWidget({
    required this.controller, required this.focusNode, required this.onClear, required this.isLoading, super.key,
  });
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onClear;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final l10n = AppLocalizations.of(context);
    final isFocused = useListenableSelector(focusNode, () => focusNode.hasFocus);
    final hasContent = useListenableSelector(controller, () => controller.text.isNotEmpty);

    // Determine border color based on state - following sign-in page style
    Color borderColor;
    if (isFocused) {
      borderColor = theme.primaryColor;
    } else if (hasContent) {
      borderColor = theme.typo;
    } else {
      borderColor = theme.divider;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        children: [
          // Search icon
          Expanded(
            child: Column(
              children: [
                TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  style: theme.b1.copyWith(color: theme.typo),
                  cursorColor: theme.typo,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.only(bottom: 8),
                    isDense: true,
                    labelText: l10n.search_search,
                    labelStyle: theme.b1.copyWith(color: theme.secondaryElements),
                    floatingLabelBehavior: FloatingLabelBehavior.never,
                  ),
                ),
                // Divider line - following sign-in page style
                Container(
                  height: 1,
                  width: double.infinity,
                  color: borderColor,
                ),
              ],
            ),
          ),

          // Suffix icon (loading or clear) - following current functionality
          const SizedBox(width: 16),
          if (isLoading || !hasContent)
            SvgPicture.asset(
              Assets.svgs.search,
              width: 32,
              height: 32,
              colorFilter: ColorFilter.mode(
                theme.typo,
                BlendMode.srcIn,
              ),
            )
          else
            GestureDetector(
              onTap: onClear,
              child: SvgPicture.asset(
                Assets.svgs.close,
                width: 32,
                height: 32,
                colorFilter: ColorFilter.mode(
                  theme.typo,
                  BlendMode.srcIn,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
