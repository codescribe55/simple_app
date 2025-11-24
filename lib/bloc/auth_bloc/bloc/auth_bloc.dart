import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/data/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {

    /* ------------------------------------------------------------
      🔵 SIGN UP
    ------------------------------------------------------------ */
    on<SignUpEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await authRepository.signUp(
          phone: event.phone,
          mpin: event.mpin,
          fullName: event.fullName,
        );

        if (result) {
          emit(AuthSuccess("Signup successful"));
        } else {
          emit(AuthError("Signup failed"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    /* ------------------------------------------------------------
      🔵 LOGIN WITH MPIN
    ------------------------------------------------------------ */
    on<LoginWithMpinEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await authRepository.loginWithMpin(
          phone: event.phone,
          mpin: event.mpin,
        );

        if (result) {
          emit(AuthAuthenticated());
        } else {
          emit(AuthError("Invalid phone or mPIN"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    /* ------------------------------------------------------------
      🔵 VALIDATE SESSION TOKEN (auto-login)
    ------------------------------------------------------------ */
    on<ValidateSessionEvent>((event, emit) async {
      emit(AuthLoading());

      final valid = await authRepository.validateSession();

      if (valid) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthInitial());
      }
    });

    /* ------------------------------------------------------------
      🔵 LOGOUT
    ------------------------------------------------------------ */
    on<LogoutEvent>((event, emit) async {
      await authRepository.logout();
      emit(AuthInitial());
    });
  }
}
