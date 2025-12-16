abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginOTPRequestedState extends LoginState {
  final String verificationId;
  LoginOTPRequestedState(this.verificationId);
}

class LoginSuccessState extends LoginState {}

class LoginFailureState extends LoginState {
  final String message;
  LoginFailureState(this.message);
}
