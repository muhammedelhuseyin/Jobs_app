import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class loginBotton extends StatelessWidget {
  const loginBotton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.widther,
  });

  final String buttonText;
  final VoidCallback onPressed;
  final double? widther;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      elevation: 6,
      color: Appcolors.primarycolor,
      minWidth: widther ?? 323,
      height: 60,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Text(
        buttonText,
        style: Styles.poppinsSemiBold20.copyWith(color: Colors.white),
      ),
    );
  }
}
