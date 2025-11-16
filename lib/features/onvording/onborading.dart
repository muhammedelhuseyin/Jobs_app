import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/features/onvording/widgets/on_boradinf_appbar.dart';
import 'package:Jobs_app/features/onvording/widgets/on_borading_btm_row.dart';
import 'package:Jobs_app/features/onvording/widgets/on_borading_desc.dart';
import 'package:Jobs_app/features/onvording/widgets/on_borading_title.dart';

class onBoradingScreen extends StatelessWidget {
  const onBoradingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        dividerTheme: DividerThemeData(color: Colors.transparent),
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(100),
          child: OnBoradingAppBar(),
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
          child: Column(
            children: [
              Image.asset(Images.welcome_image),
              SizedBox(height: 20),
              OnBoradingtitle(),
              SizedBox(height: 20),
              OnBoradingDesc(),
              SizedBox(height: 40),

              OnBoradingBtmRow(),
            ],
          ),
        ),
      ),
    );
  }
}
