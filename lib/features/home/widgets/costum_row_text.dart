import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class CostumRowText extends StatelessWidget {
  const CostumRowText({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Styles.poppinsSemiBold20.copyWith(
            color: Appcolors.primarycolor,
          ),
        ),
        Text(
          subtitle,
          style: Styles.poppinsmedium14.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
