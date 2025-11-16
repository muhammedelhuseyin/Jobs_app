import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/strings.dart';

class OnBoradingDesc extends StatelessWidget {
  const OnBoradingDesc({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      Strings.onbordingdescription,
      style: TextStyle(fontSize: 18),
      textAlign: TextAlign.center,
    );
  }
}
