import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/auth/login/login.dart';
import 'package:Jobs_app/features/auth/login/widgets/costum_text_filed.dart';
import 'package:Jobs_app/features/auth/login/widgets/login_bottom.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 97, horizontal: 26.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Create Account", style: Styles.poppinsbold24),
              SizedBox(height: 34),
              Text(
                "Create an account so you can explore all the existing jobs",
                style: Styles.poppinsmedium16,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 63),
              CostumTextFiled(hindtext: 'Email'),
              SizedBox(height: 26),
              CostumTextFiled(hindtext: 'Password'),
              SizedBox(height: 26),
              CostumTextFiled(hindtext: 'Confirm Password'),
              SizedBox(height: 30),
              loginBotton(buttonText: 'Sign Up', onPressed: () {}),
              SizedBox(height: 40),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                ),
                child: Text(
                  "Already have an account",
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
