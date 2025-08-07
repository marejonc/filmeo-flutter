import 'package:filmeo/domain/use_cases/auth/get_session_id.dart';
import 'package:filmeo/domain/use_cases/auth/is_authenticated.dart';
import 'package:filmeo/domain/use_cases/auth/sign_out.dart';
import 'package:filmeo/presentation/pages/auth/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._isAuthenticated,
    this._signOut,
    this._getSessionId,
  ) : super(AuthInitialState());
  final IsAuthenticated _isAuthenticated;
  final SignOut _signOut;
  final GetSessionId _getSessionId;

  Future<void> init() async {
    try {
      final isAuthenticated = await _isAuthenticated();
      if (isAuthenticated) {
        // Get session ID from repository to include in authenticated state
        final sessionId = await _getSessionId();
        if (sessionId != null) {
          emit(AuthenticatedState(sessionId));
        } else {
          emit(NotAuthenticatedState());
        }
      } else {
        emit(NotAuthenticatedState());
      }
    } catch (e) {
      emit(NotAuthenticatedState());
    }
  }

  Future<void> signOut() async {
    try {
      await _signOut();
      emit(NotAuthenticatedState());
    } catch (e) {
      // Even if sign out fails, consider user as not authenticated
      emit(NotAuthenticatedState());
    }
  }

  void setSessionId(String sessionId) {
    emit(AuthenticatedState(sessionId));
  }
}
