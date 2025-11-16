import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/lists.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFD),
      appBar: AppBar(
        surfaceTintColor: Color(0xffFAFAFD),
        backgroundColor: Color(0xffFAFAFD),
        centerTitle: true,
        title: Text(
          "Settings",
          style: Styles.poppinsSemiBold16.copyWith(fontSize: 18),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text(
                "Applications",
                style: Styles.poppinsemiBold14.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 5),
              ...List.generate(6, (index) {
                return ListTile(
                  leading: Image.asset(Applist.settingsicon[index], scale: 3.9),
                  title: Text(
                    Applist.settingstitle[index],
                    style: index == 5
                        ? TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                          )
                        : Styles.poppinsmedium16,
                  ),
                );
              }),
              SizedBox(height: 30),
              Text(
                "About",
                style: Styles.poppinsmedium14.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 5),
              ...List.generate(5, (index) {
                return ListTile(
                  leading: Image.asset(
                    Applist.settingsicon[index + 6],
                    scale: 3.9,
                  ),
                  title: Text(
                    Applist.settingstitle[index + 6],
                    style: Styles.poppinsmedium16,
                  ),
                );
              }),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
