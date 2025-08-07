import 'package:filmeo/domain/use_cases/auth/sign_in_with_email.dart';
import 'package:filmeo/presentation/pages/auth/cubit/sign_in_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this._signInWithEmail) : super(const SignInInitialState());
  final SignInWithEmail _signInWithEmail;

  void updateEmail(String email) {
    final currentState = state;
    if (currentState is SignInInitialState) {
      emit(SignInInitialState(email: email, password: currentState.password));
    }
  }

  void updatePassword(String password) {
    final currentState = state;
    if (currentState is SignInInitialState) {
      emit(SignInInitialState(email: currentState.email, password: password));
    }
  }

  Future<void> signIn() async {
    final currentState = state;
    if (currentState is SignInInitialState) {
      try {
        final session = await _signInWithEmail(
          email: currentState.email,
          password: currentState.password,
        );
        emit(SignInSuccessState(session.sessionId));
      } catch (e) {
        emit(
          SignInInitialState(
            email: currentState.email,
            password: currentState.password,
            errorMessage: e.toString(),
          ),
        );
      }
    }
  }

  void clearError() {
    final currentState = state;
    if (currentState is SignInInitialState && currentState.errorMessage != null) {
      emit(
        SignInInitialState(
          email: currentState.email,
          password: currentState.password,
        ),
      );
    }
  }

  void reset() {
    emit(const SignInInitialState());
  }
}
