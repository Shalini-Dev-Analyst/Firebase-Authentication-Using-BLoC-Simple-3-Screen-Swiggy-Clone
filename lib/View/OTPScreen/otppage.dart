import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Services/API Services/products_api.dart';
import '../../Services/Repositories/Product_Repository.dart';
import '../../ViewModels/LoginScreen/Login_Bloc.dart';
import '../../ViewModels/LoginScreen/Login_Event.dart';
import '../../ViewModels/LoginScreen/Login_State.dart';
import '../../ViewModels/Product Card/Product_Card_Bloc.dart';
import '../../ViewModels/Product Card/Product_Card_Event.dart';
import '../HomeScreen/HomeScreen.dart';

class OtpPage extends StatelessWidget {
  final String verificationId;
  OtpPage({required this.verificationId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final List<TextEditingController> otpControllers = List.generate(6,(_) => TextEditingController(),);
    final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

    return Scaffold(
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            // Navigate to Homescreen with ProductBloc
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider<ProductBloc>(
                  create: (_) => ProductBloc(
                    repository: ProductRepository(ProductApiService()),
                  )..add(FetchProduct()),
                  child: Homescreen(),
                ),
              ),
            );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Login Successful")),
            );
          } else if (state is LoginFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(color: Color(0XFFffffff)),
              ),
            ),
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
                width: screenWidth * 1,
                decoration: BoxDecoration(
                  color: Color(0XFFFC8019),
                  border: Border.all(color: Color(0XFFFC8019)),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                        vertical: screenHeight * 0.05,
                      ),
                      child: Text(
                        "Enter OTP",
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(6, (index) {
                              return SizedBox(
                                width: screenWidth * 0.11,
                                child: TextField(
                                  controller: otpControllers[index],
                                  focusNode: focusNodes[index],
                                  keyboardType: TextInputType.number,
                                  maxLength: 1,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.roboto(
                                    fontSize: screenHeight * 0.02,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: "",
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.isNotEmpty && index < 5) {
                                      focusNodes[index + 1].requestFocus();
                                    }
                                  },
                                ),
                              );
                            }),
                          ),
                          SizedBox(height: screenHeight * 0.06),
                          ElevatedButton(
                            onPressed: () {
                              String otp = otpControllers
                                  .map((e) => e.text)
                                  .join();

                              if (otp.length != 6) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Please enter valid 6-digit OTP",
                                    ),
                                  ),
                                );
                                return;
                              }

                              context.read<LoginBloc>().add(
                                VerifyOtpRequested(
                                  verificationId: verificationId,
                                  otp: otp,
                                ),
                              );
                            },
                            child: Text(
                              "Verify OTP",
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
      ),
    );
  }
}
