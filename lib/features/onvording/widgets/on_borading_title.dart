import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/strings.dart';
import 'package:Jobs_app/core/theme/Colors.dart';

class OnBoradingtitle extends StatelessWidget {
  const OnBoradingtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 290,

      child: Text(
        Strings.onbordingsubtitle,
        style: TextStyle(
          color: Appcolors.primarycolor,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
