import 'package:equatable/equatable.dart';

sealed class SignInState extends Equatable {
  const SignInState();

  @override
  List<Object?> get props => [];
}

final class SignInInitialState extends SignInState {
  const SignInInitialState({
    this.email = '',
    this.password = '',
    this.errorMessage,
  });
  final String email;
  final String password;
  final String? errorMessage;

  @override
  List<Object?> get props => [email, password, errorMessage];
}

final class SignInSuccessState extends SignInState {
  const SignInSuccessState(this.sessionId);
  final String sessionId;

  @override
  List<Object?> get props => [sessionId];
}
