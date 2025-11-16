import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/strings.dart';
import 'package:Jobs_app/core/theme/Colors.dart';

class OnBoradingAppBar extends StatelessWidget {
  const OnBoradingAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 100,
      iconTheme: IconThemeData(color: Colors.black, size: 27),

      title: Text(
        Strings.onbordingtitle,
        style: TextStyle(
          color: Appcolors.primarycolor,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsetsGeometry.only(right: 18),
          child: Icon(Icons.arrow_forward_ios),
        ),
      ],
    );
  }
}
