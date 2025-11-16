import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/massages/widgets/costum_list_tile.dart';

class MassagesScreen extends StatelessWidget {
  MassagesScreen({super.key});

  final List<String> companies = ["Google", "Microsoft", "Hp"];
  final List<String> person = [
    "Erik John",
    "Nicolas Pooran",
    "Jessica Jenith",
    "Rowling Kint",
  ];
  final List<String> subtitle = [
    "Are you available for an intervi......",
    "We are looking forward to takin.....",
    "Are you available for an interview ...............",
  ];
  final List<String> prsubtitle = [
    "We are looking for a web develo....",
    "I checked your portfolio. It looks ....",
    "Are you available for an interview ...............",
    "Are you available for an interview ...............",
  ];
  final List<String> trailing = ["2", "4", "1"];
  final List<String> prtrailing = ["2", "4", "1", "8"];
  final List<String> leading = [
    Images.google_icon,
    Images.microsoft_icon,
    Images.hp_icon,
  ];
  final List<String> prleading = [
    Images.image1,
    Images.image2,
    Images.image3,
    Images.image4,
  ];
  final List<bool> isRead = [false, false, true];
  final List<bool> prisRead = [false, false, true, true];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Massages", style: Styles.poppinsmedium16),
        actions: [
          Image.asset(
            Images.search_icon,
            scale: 3,
            color: Appcolors.iconcolor1,
          ),
          SizedBox(width: 20),
          Image.asset(Images.edit_icon, scale: 3.2),
          SizedBox(width: 20),
        ],
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white70, // منع التغيير
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              TextField(
                decoration: (InputDecoration(
                  prefixIcon: Image.asset(
                    Images.search_icon,
                    scale: 3,
                    color: Appcolors.iconcolor1,
                  ),
                  hintText: "Search a chat or message",
                  hintStyle: Styles.PoppinsRegular15,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                )),
              ),
              SizedBox(height: 24),
              Text(
                "Companies",
                style: Styles.poppinsemiBold14.copyWith(fontSize: 16),
              ),
              SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: companies.length,
                itemBuilder: (context, index) {
                  return CostumListTile(
                    leading: leading,
                    companies: companies,
                    subtitle: subtitle,
                    isRead: isRead,
                    trailing: trailing,
                    index: index,
                  );
                },
              ),
              SizedBox(height: 16),

              Text(
                "Individual Messages",
                style: Styles.poppinsemiBold14.copyWith(fontSize: 16),
              ),
              SizedBox(height: 8),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: person.length,
                itemBuilder: (context, index) {
                  return CostumListTile(
                    leading: prleading,
                    companies: person,
                    subtitle: prsubtitle,
                    isRead: prisRead,
                    trailing: prtrailing,
                    index: index,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
