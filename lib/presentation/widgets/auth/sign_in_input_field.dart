import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignInInputField extends HookWidget {
  const SignInInputField({
    required this.label, super.key,
    this.value,
    this.placeholder,
    this.isPassword = false,
    this.onChanged,
    this.hasError = false,
    this.errorMessage,
  });
  final String label;
  final String? value;
  final String? placeholder;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final bool hasError;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<AppTheme>()!;
    final focusNode = useFocusNode();
    final isFocused = useListenableSelector(focusNode, () => focusNode.hasFocus);
    final isPasswordVisible = useState(false);
    final controller = useTextEditingController(text: value);

    final hasContent = (value?.isNotEmpty ?? false) || isFocused;
    final showPasswordIcon = isPassword && (value?.isNotEmpty ?? false);

    // Determine border color based on state
    Color borderColor;
    if (hasError) {
      borderColor = theme.error;
    } else if (isFocused) {
      borderColor = theme.primaryColor;
    } else if (hasContent) {
      borderColor = theme.typo;
    } else {
      borderColor = theme.divider;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Input field container
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Input field with optional icon
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    obscureText: isPassword && !isPasswordVisible.value,
                    onChanged: onChanged,
                    style: theme.b1,
                    obscuringCharacter: '*',
                    cursorColor: theme.typo,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.only(bottom: 8),
                      isDense: true,
                      labelText: label,
                      labelStyle: theme.b1.copyWith(color: theme.secondaryElements),
                      floatingLabelStyle: theme.info,
                    ),
                  ),
                ),

                // Password visibility toggle icon
                if (showPasswordIcon) ...[
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      isPasswordVisible.value = !isPasswordVisible.value;
                    },
                    child: SvgPicture.asset(
                      isPasswordVisible.value ? Assets.svgs.eyeShow : Assets.svgs.eyeHide,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        theme.typo,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ],
            ),

            // Divider line
            Container(
              height: 1,
              width: double.infinity,
              color: borderColor,
            ),
          ],
        ),

        // Error message
        if (hasError && errorMessage != null) ...[
          const SizedBox(height: 8),
          Text(
            errorMessage!,
            style: theme.b8.copyWith(color: theme.error),
          ),
        ],
      ],
    );
  }
}
