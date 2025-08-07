import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilmeoSnackbar extends StatelessWidget {
  const FilmeoSnackbar({
    required this.message,
    required this.onClose,
    super.key,
  });

  final String message;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return Container(
      width: MediaQuery.sizeOf(context).width - 48,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: theme.primaryColor,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              message,
              style: theme.b8.copyWith(color: theme.white),
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: onClose,
            child: SvgPicture.asset(
              Assets.svgs.close24,
              colorFilter: ColorFilter.mode(
                theme.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Shows a custom snackbar with Filmeo styling
  static void show(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder:
          (context) => Positioned(
            top: 24,
            left: 24,
            child: Material(
              color: Colors.transparent,
              child: FilmeoSnackbar(
                message: message,
                onClose: () {
                  overlayEntry.remove();
                },
              ),
            ),
          ),
    );

    overlay.insert(overlayEntry);

    // Auto dismiss after duration
    Future.delayed(duration, () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }
}
