import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/nav_bar_btm.dart';

class SuccessfulScreen extends StatelessWidget {
  const SuccessfulScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Images.Done_icon, scale: 4),
            Text(
              "Successful",
              style: Styles.poppinsbold24.copyWith(color: Colors.black),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: 270,
              child: Text(
                "You’ve successfully applied to Spotify UX Intern role.",
                textAlign: TextAlign.center,
                style: Styles.PoppinsRegular15,
              ),
            ),
            SizedBox(height: 88),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: Size(340, 58),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Appcolors.primarycolor),
                ),
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NavBarBtm()),
                );
              },
              child: Text(
                "Browse Jobs",
                style: Styles.poppinsmedium16.copyWith(
                  color: Appcolors.primarycolor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
