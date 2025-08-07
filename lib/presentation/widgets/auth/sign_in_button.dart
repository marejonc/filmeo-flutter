import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';

class SignInButton extends StatelessWidget {
  const SignInButton({
    required this.onPressed, required this.isEnabled, super.key,
  });
  final VoidCallback? onPressed;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;

    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: theme.primaryColor,
        foregroundColor: theme.buttonText,
        disabledBackgroundColor: theme.buttonInactive,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        'Sign In',
        style: theme.b2.copyWith(
          fontWeight: FontWeight.w600,
          color: isEnabled ? theme.buttonText : theme.typo.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
