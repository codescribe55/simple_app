import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/data/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<SendOtpEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.sendOtp(event.phoneNumber);
        emit(OtpSent());
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<VerifyOtpEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final success = await authRepository.verifyOtp(event.otp);
        if (success) {
          emit(Authenticated());
        } else {
          emit(const AuthError("Invalid OTP"));
        }
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<LogoutEvent>((event, emit) async {
      await authRepository.logout();
      emit(AuthInitial());
    });
  }
}
