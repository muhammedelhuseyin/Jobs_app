import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/strings.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/features/auth/Register/register.dart';
import 'package:Jobs_app/features/auth/login/login.dart';

class OnBoradingBtmRow extends StatelessWidget {
  const OnBoradingBtmRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.primarycolor,
            minimumSize: Size(150, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 5,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
          },
          child: Text(
            Strings.login,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RegisterPage()),
            );
          },

          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Appcolors.primarycolor),
            ),
            minimumSize: Size(150, 50),
          ),
          child: Text(
            Strings.register,
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
      ],
    );
  }
}
