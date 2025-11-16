import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class CostumSearch extends StatelessWidget {
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final bool showFocusBorder; // ✅ للتحكم بظهور اللون عند الضغط

  const CostumSearch({
    super.key,
    this.onTap,
    this.controller,
    this.onChanged,
    this.readOnly = false,
    this.showFocusBorder = false, // ✅ افتراضياً ما يظهر
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            onTap: onTap,
            readOnly: readOnly,
            enableInteractiveSelection: !readOnly,
            decoration: InputDecoration(
              hintText: "Search a job or position",
              hintStyle: Styles.PoppinsRegular15.copyWith(color: Colors.grey),
              prefixIcon: Image.asset(
                Images.search_icon,
                scale: 3,
                width: 5,
                height: 5,
                color: Colors.grey,
              ),
              filled: true,
              fillColor: Appcolors.textfiled,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: showFocusBorder ? Color(0xff356899) : Colors.white,
                  width: showFocusBorder ? 2.0 : 1.0, // ✅ سُمك أكبر للوضوح
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Container(
          height: 57,
          width: 50,
          decoration: BoxDecoration(
            color: Appcolors.textfiled,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(
            Images.filter_icon,
            scale: 3,
            color: Color(0xff356899),
          ),
        ),
      ],
    );
  }
}
