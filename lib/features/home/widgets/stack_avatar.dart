import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';

class StackAvatar extends StatelessWidget {
  const StackAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Scaffold.of(context).openDrawer();
      },
      child: Stack(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(Images.avatar_image),
          ),
          Positioned(
            right: 0,
            child: CircleAvatar(
              radius: 10,
              backgroundColor: Colors.white,
              child: CircleAvatar(radius: 6, backgroundColor: Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}
