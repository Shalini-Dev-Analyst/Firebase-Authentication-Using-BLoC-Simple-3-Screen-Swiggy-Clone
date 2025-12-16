abstract class LoginEvent {}

class LoginInRequested extends LoginEvent {
  final String phone;
  LoginInRequested(this.phone);
}

class VerifyOtpRequested extends LoginEvent {
  final String verificationId;
  final String otp;

  VerifyOtpRequested({required this.verificationId, required this.otp});
}
