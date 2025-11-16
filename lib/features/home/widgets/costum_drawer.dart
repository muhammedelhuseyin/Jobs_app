import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/helper/lists.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class Costum_drawer extends StatelessWidget {
  const Costum_drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          SizedBox(
            height: 245,
            child: DrawerHeader(
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(Images.avatar_image),
                    radius: 50,
                  ),
                  SizedBox(height: 12),
                  Text("Muhammed EL HUSSEYİN", style: Styles.poppinsSemiBold20),
                  SizedBox(height: 4),
                  Row(
                    spacing: 3,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Flutter Delevoper",
                        style: Styles.PoppinsRegular15.copyWith(fontSize: 12),
                      ),
                      Image.asset(Images.chek_icon, scale: 3),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    "View Profile",
                    style: Styles.poppinsmedium16.copyWith(
                      color: Appcolors.primarycolor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: Applist.drawerlist.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).push(
                      MaterialPageRoute(builder: (_) => Applist.pages[index]),
                    );
                  },
                  leading: Image.asset(Applist.drawerlist[index], scale: 3.9),
                  title: Text(
                    Applist.drawertext[index],
                    style: Styles.poppinsmedium14.copyWith(fontSize: 15),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              backgroundColor: Appcolors.primarycolor,
              minimumSize: Size(193, 58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {},
            label: Text(
              "Go Premium",
              style: Styles.poppinsmedium16.copyWith(color: Colors.white),
            ),
            icon: Image.asset(Images.Premium_icon, scale: 3.9),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
