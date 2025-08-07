import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';

/// A primary button component with active and inactive states.
///
/// This button follows the design system with:
/// - Rectangular shape (no border radius)
/// - Orange background when active, dark background when inactive
/// - White text when active, gray text when inactive
/// - Fixed height with flexible width
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.isActive = true,
    this.width,
  });

  /// The text to display on the button
  final String text;

  /// Callback when the button is pressed
  final VoidCallback? onPressed;

  /// Whether the button is in active state (affects appearance)
  final bool isActive;

  /// Optional width override. If null, takes available width
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;

    // Colors based on active state
    final backgroundColor = isActive ? theme.primaryColor : theme.buttonInactive;

    final textColor = isActive ? theme.white : theme.buttonText;

    return SizedBox(
      width: width,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero, // Fully rectangular
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          minimumSize: Size(width ?? double.infinity, 56),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Center(
          child: Text(
            text,
            style: theme.b2.copyWith(
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
