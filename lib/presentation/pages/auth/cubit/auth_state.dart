import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitialState extends AuthState {}

final class AuthenticatedState extends AuthState {
  const AuthenticatedState(this.sessionId);
  final String sessionId;

  @override
  List<Object?> get props => [sessionId];
}

final class NotAuthenticatedState extends AuthState {}
