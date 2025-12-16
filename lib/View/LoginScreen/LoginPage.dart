import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../ViewModels/LoginScreen/Login_Bloc.dart';
import '../../ViewModels/LoginScreen/Login_Event.dart';
import '../../ViewModels/LoginScreen/Login_State.dart';
import '../OTPScreen/otppage.dart';
import '../HomeScreen/HomeScreen.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginOTPRequestedState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<LoginBloc>(),
                  child: OtpPage(verificationId: state.verificationId),
                ),
              ),
            );
          }
          if (state is LoginSuccessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homescreen()),
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Login Successful")));
          }
          if (state is LoginFailureState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // Show loader if loading
              if (state is LoginLoadingState)
                Stack(
                  children: [
                    // Background layer 1 - very faint
                    Positioned.fill(
                      child: Image.asset(
                        "assets/doo-removebg-preview.png",
                        opacity: AlwaysStoppedAnimation(0.07),
                        fit: BoxFit.fill,
                        color: Color(0XFFFC8019),
                      ),
                    ),
                    // Background layer 2 - slightly visible
                    Positioned.fill(
                      child: Image.asset(
                        "assets/doodle-removebg-preview.png",
                        opacity: AlwaysStoppedAnimation(0.8),
                        fit: BoxFit.contain,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0XFFFC8019),
                        ),
                      ),
                    ),
                  ],
                )
              else
                // Login form content
                Stack(
                  children: [
                    Positioned(
                      top: screenHeight * 0.04,
                      left: screenWidth * 0.04,
                      right: screenWidth * 0.04,
                      bottom: screenHeight * 0.5,
                      child: Image.asset("assets/logo.png"),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: screenHeight * 0.5,
                        width: screenWidth,
                        decoration: BoxDecoration(
                          color: Color(0XFFFC8019),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.06,
                                vertical: screenHeight * 0.05,
                              ),
                              child: Text(
                                "Log In",
                                style: GoogleFonts.roboto(
                                  fontSize: screenHeight * 0.028,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.06,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    style: GoogleFonts.roboto(
                                      fontSize: screenHeight * 0.018,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    decoration: InputDecoration(
                                      labelText: "Phone Number",
                                      labelStyle: GoogleFonts.roboto(
                                        fontSize: screenHeight * 0.018,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      hintText: "Enter your phone number",
                                      hintStyle: GoogleFonts.roboto(
                                        fontSize: screenHeight * 0.014,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.06),
                                  ElevatedButton(
                                    onPressed: () {
                                      final rawPhone = _phoneController.text
                                          .trim();

                                      if (rawPhone.length != 10) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "Enter a valid 10-digit mobile number",
                                            ),
                                          ),
                                        );
                                        return;
                                      }

                                      final phone = "+91$rawPhone";
                                      context.read<LoginBloc>().add(
                                        LoginInRequested(phone),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      minimumSize: Size(double.infinity, 50),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      "Send OTP",
                                      style: GoogleFonts.roboto(
                                        fontSize: screenHeight * 0.018,
                                        color: Color(0XFFFC8019),
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}
