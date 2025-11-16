import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/auth/Register/register.dart';
import 'package:Jobs_app/features/auth/login/widgets/costum_text_filed.dart';
import 'package:Jobs_app/features/auth/login/widgets/login_bottom.dart';
import 'package:Jobs_app/features/nav_bar_btm.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 97, horizontal: 26.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Login here", style: Styles.poppinsbold24),
              SizedBox(height: 34),
              Text(
                "Welcome back you’ve been missed!",
                style: Styles.poppinsmedium16,
              ),
              SizedBox(height: 89),
              CostumTextFiled(hindtext: 'Email'),
              SizedBox(height: 29),
              CostumTextFiled(hindtext: 'Password'),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  "Forgot your password?",
                  style: Styles.poppinsemiBold14.copyWith(
                    color: Appcolors.primarycolor,
                  ),
                ),
              ),
              SizedBox(height: 30),
              loginBotton(
                buttonText: 'Sign In',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NavBarBtm()),
                  );
                },
              ),
              SizedBox(height: 40),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterPage()),
                ),
                child: Text(
                  "Create new account",
                  style: Styles.poppinsemiBold14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
