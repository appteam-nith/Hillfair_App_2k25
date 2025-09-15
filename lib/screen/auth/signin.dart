import 'package:flutter/material.dart';
import 'package:hillfair_app_frontend/widgets/custom_button.dart';
import 'package:hillfair_app_frontend/widgets/custom_text_feild.dart';
import 'package:hillfair_app_frontend/widgets/google_button.dart';
import 'package:hillfair_app_frontend/widgets/uihelper.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController logincontroller = TextEditingController();
  final TextEditingController googlecontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    super.dispose();

    passwordcontroller.dispose();
    super.dispose();

    logincontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 45),
          Row(
            children: [
              SizedBox(width: 59),
              UiHelper.CustomImage(img: "signin.jpg", w: 294, h: 216),
            ],
          ),
          SizedBox(height: 20),
          UiHelper.CustomText(
            text: "Sign In",
            color: Color.fromARGB(255, 70, 71, 143),
            fontweight: FontWeight.w700,
            fontsize: 35,
            fontfamily: "bold"
          ),
          SizedBox(height: 30),
          UiHelper.CustomText(
            text: "Enter valid user name & password to continue",
            color: Colors.black,
            fontweight: FontWeight.w300,
            fontsize: 13,
          ),
          SizedBox(height: 30),
          CustomTextField(
            controller: emailcontroller,
            hintText: "Email Address",
            backgroundColor: Colors.white,
            borderColor: Color.fromARGB(255, 42, 91, 190),
            hintFontSize: 20,
            hintFontWeight: FontWeight.w500,
            prefixIcon: Image.asset("assets/images/mailicon.png"),
          ),
          SizedBox(height: 30),
          CustomTextField(
            controller: passwordcontroller,
            hintText: "Password",
            hintFontSize: 20,
            hintFontWeight: FontWeight.w500,
            prefixIcon: Image.asset("assets/images/Vector.png"),
            backgroundColor: Colors.white,
          ),
          SizedBox(height: 16),
          Row(
            children: [
              SizedBox(width: 245),
              UiHelper.CustomText(
                text: "Forgot Password?",
                color: Color.fromARGB(255, 42, 91, 190),
                fontweight: FontWeight.w600,
                fontsize: 16,
              ),
            ],
          ),
          SizedBox(height: 20),
          CustomTextField(
            controller: logincontroller,
            hintText: "Login",
            hintFontSize: 22,
            hintFontWeight: FontWeight.w700,
            backgroundColor: Color.fromARGB(255, 1, 103, 255),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),

          UiHelper.CustomText(
            text: "---- Or Continue with -----",
            color: Color.fromARGB(255, 0, 0, 0),
            fontweight: FontWeight.w300,
            fontsize: 20,
          ),
          SizedBox(height: 20),
          GoogleButton(
            onPressed: () {},
            width: 350,
            height: 60,
            borderRadius: 50,
            backgroundColor: Color(0xffF2F6FD),
            borderColor: Colors.white,
            text: "Google",
            textColor: Color(0xff2A5BBE),
            fontWeight: FontWeight.w700,
            fontFamily: "bold",
            fontSize: 32,
            prefixIcon: Image.asset("assets/images/Group 37.png"),
          ),
        ],
      ),
    );
  }
}
