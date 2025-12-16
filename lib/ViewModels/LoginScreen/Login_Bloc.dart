import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Login_Event.dart';
import 'Login_State.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  LoginBloc() : super(LoginInitialState()) {
    on<LoginInRequested>(_onLoginRequested);
    on<VerifyOtpRequested>(_onVerifyOtpRequested);
  }

  Future<void> _onLoginRequested(
      LoginInRequested event,
      Emitter<LoginState> emit,
      ) async {
    emit(LoginLoadingState());

    // Check for test number first (emulator-friendly)
    if (event.phone == "+91843849797") {
      emit(LoginOTPRequestedState("test_verification_id"));
      return;
    }

    final completer = Completer<void>();

    await _auth.verifyPhoneNumber(
      phoneNumber: event.phone,

      verificationCompleted: (credential) async {
        // Auto-verification succeeded
        await _auth.signInWithCredential(credential);
        if (!emit.isDone) emit(LoginSuccessState());
        completer.complete();
      },

      verificationFailed: (e) {
        if (!emit.isDone) emit(LoginFailureState(e.message ?? "Verification failed"));
        completer.complete();
      },

      codeSent: (verificationId, resendToken) {
        if (!emit.isDone) emit(LoginOTPRequestedState(verificationId));
        completer.complete();
      },

      codeAutoRetrievalTimeout: (verificationId) {
        if (!emit.isDone) emit(LoginOTPRequestedState(verificationId));
        completer.complete();
      },

      timeout: const Duration(seconds: 60),
    );

    await completer.future;
  }

  Future<void> _onVerifyOtpRequested(
      VerifyOtpRequested event,
      Emitter<LoginState> emit,
      ) async {
    emit(LoginLoadingState());

    try {
      // Handle emulator test OTP
      if (event.verificationId == "test_verification_id" && event.otp == "123456") {
        emit(LoginSuccessState());
        return;
      }

      final credential = PhoneAuthProvider.credential(
        verificationId: event.verificationId,
        smsCode: event.otp,
      );

      await _auth.signInWithCredential(credential);
      emit(LoginSuccessState());
    } on FirebaseAuthException catch (_) {
      emit(LoginFailureState("Invalid OTP"));
    }
  }
}
