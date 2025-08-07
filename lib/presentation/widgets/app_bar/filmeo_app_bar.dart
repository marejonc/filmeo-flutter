import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilmeoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FilmeoAppBar({
    required this.title,
    super.key,
    this.onSearch,
    this.onLogout,
  });
  final String title;
  final VoidCallback? onSearch;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Material(
      color: theme.background,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // AppBar content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: 56,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left: Logout icon
                  IconButton(
                    icon: SvgPicture.asset(
                      Assets.svgs.logout,
                      width: 32,
                      height: 32,
                      colorFilter: ColorFilter.mode(
                        theme.typo,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: onLogout,
                  ),
                  const SizedBox(width: 8),
                  // Center: Title
                  Expanded(
                    child: Text(
                      title,
                      style: theme.h4,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Right: Search icon
                  IconButton(
                    icon: SvgPicture.asset(
                      Assets.svgs.search,
                      width: 32,
                      height: 32,
                      colorFilter: ColorFilter.mode(
                        theme.typo,
                        BlendMode.srcIn,
                      ),
                    ),
                    onPressed: onSearch,
                  ),
                ],
              ),
            ),
          ),
          // Divider
          Container(
            height: 0.75,
            color: theme.divider,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
