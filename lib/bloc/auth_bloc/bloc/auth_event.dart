abstract class AuthEvent {}

class SignUpEvent extends AuthEvent {
  final String phone;
  final String mpin;
  final String? fullName;

  SignUpEvent(
    this.fullName, {
    required this.phone,
    required this.mpin,
  });
}

class LoginWithMpinEvent extends AuthEvent {
  final String phone;
  final String mpin;

  LoginWithMpinEvent({
    required this.phone,
    required this.mpin,
  });
}

class ValidateSessionEvent extends AuthEvent {}

class LogoutEvent extends AuthEvent {}
