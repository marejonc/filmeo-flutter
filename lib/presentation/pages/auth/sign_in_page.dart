import 'package:filmeo/gen/assets.gen.dart';
import 'package:filmeo/l10n/localization_utils.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_cubit.dart';
import 'package:filmeo/presentation/pages/auth/cubit/sign_in_cubit.dart';
import 'package:filmeo/presentation/pages/auth/cubit/sign_in_state.dart';
import 'package:filmeo/presentation/styles/theme.dart';
import 'package:filmeo/presentation/widgets/auth/sign_in_input_field.dart';
import 'package:filmeo/presentation/widgets/buttons/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class SignInPage extends HookWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    final signInCubit = useBloc<SignInCubit>();
    final authCubit = useBloc<AuthCubit>(closeOnDispose: false);

    final theme = context.appTheme;
    final l10n = context.l10n;

    final state = useBlocBuilder(signInCubit);

    // Listen for sign in success to update auth state
    useBlocListener<SignInCubit, SignInState>(signInCubit, (
      cubit,
      state,
      context,
    ) {
      if (state is SignInSuccessState) {
        authCubit.setSessionId(state.sessionId);
        // Show success message
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Sign in successful!')));
      }
    }, listenWhen: (state) => state is SignInSuccessState);

    // Listen for sign in errors
    useBlocListener<SignInCubit, SignInState>(
      signInCubit,
      (cubit, state, context) {
        // No-op: error indicator is now shown in the UI, not as a snackbar
      },
      listenWhen: (state) => state is SignInInitialState && state.errorMessage != null,
    );

    final hasError = state is SignInInitialState && state.errorMessage != null;
    final email = state is SignInInitialState ? state.email : '';
    final password = state is SignInInitialState ? state.password : '';

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with logo
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SvgPicture.asset(
                    Assets.svgs.logo,
                    width: 42,
                    height: 46,
                  ),
                ],
              ),
            ),
            // Error indicator (from Figma, no border radius, full bleed)
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
              alignment: Alignment.topCenter,
              child:
                  hasError
                      ? Container(
                        key: const ValueKey('error_bar'),
                        width: double.infinity,
                        color: theme.error, // Use error color from theme
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        alignment: Alignment.center,
                        child: Text(
                          state.errorMessage ?? l10n.sign_in_page_error_label,
                          textAlign: TextAlign.center,
                          style: theme.info2.copyWith(
                            color: theme.white,
                          ),
                        ),
                      )
                      : const SizedBox(
                        width: double.infinity,
                      ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.sign_in_page_hi,
                          style: theme.h1,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.sign_in_page_start_using_the_application,
                          style: theme.b1,
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Input fields
                    Column(
                      children: [
                        SignInInputField(
                          label: l10n.sign_in_page_login_field_label,
                          value: email,
                          hasError: hasError,
                          errorMessage: hasError ? l10n.sign_in_page_error_label : null,
                          onChanged: (value) {
                            signInCubit.updateEmail(value);
                          },
                        ),
                        const SizedBox(height: 16),
                        SignInInputField(
                          label: l10n.sign_in_page_password_field_label,
                          value: password,
                          isPassword: true,
                          hasError: hasError,
                          errorMessage: hasError ? l10n.sign_in_page_error_label : null,
                          onChanged: (value) {
                            signInCubit.updatePassword(value);
                          },
                        ),
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
            // Bottom button
            Padding(
              padding: const EdgeInsets.all(24),
              child: PrimaryButton(
                text: l10n.sign_in_page_log_in_button,
                isActive: state is SignInInitialState && state.email.isNotEmpty && state.password.isNotEmpty,
                onPressed: signInCubit.signIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
