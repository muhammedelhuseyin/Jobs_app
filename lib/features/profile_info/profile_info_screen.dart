import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/helper/lists.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class ProfileInfoScreen extends StatelessWidget {
  const ProfileInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFAFD),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              "Edit",
              style: Styles.poppinsmedium14.copyWith(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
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
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(Applist.profileinfosubtitle.length, (
                index,
              ) {
                return Column(
                  children: [
                    Text(
                      Applist.profileinfotitile[index],
                      style: Styles.poppinsSemiBold22,
                    ),
                    Text(
                      Applist.profileinfosubtitle[index],
                      style: Styles.poppinsmedium14,
                    ),
                  ],
                );
              }),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Resume",
                  style: Styles.poppinsSemiBold16.copyWith(
                    color: Appcolors.primarycolor,
                  ),
                ),
                Text(
                  "Make a resume",
                  style: Styles.PoppinsRegular15.copyWith(
                    color: Appcolors.primarycolor,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              width: 327,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 23),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: 32,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Appcolors.primarycolor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "CV",
                            style: Styles.poppinsmedium14.copyWith(
                              fontSize: 8,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              "Muhammed EL husseyin",
                              style: Styles.poppinsmedium14,
                            ),
                            Text(
                              "Flutter Developer",
                              style: Styles.poppinsmedium14.copyWith(
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          alignment: Alignment.center,
                          width: 32,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Appcolors.primarycolor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "PDF",
                            style: Styles.poppinsmedium14.copyWith(
                              fontSize: 8,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Creative UX Designer with 6+ years of experience in optimizing user experience through innovative solutions and dynamic interface designs. Successful in enhancing user engag-ement for well-known brands, providing a compelling user experience to improve brand loyalty and customer retention.  ",
                      style: Styles.poppinsmedium14.copyWith(fontSize: 9),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Portfolio",
                  style: Styles.poppinsSemiBold16.copyWith(
                    color: Appcolors.primarycolor,
                  ),
                ),
                Text("See all", style: Styles.PoppinsRegular15),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (index) {
                return Container(
                  height: 98,
                  width: 98,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(Applist.Portfolioimage[index]),
                );
              }),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (index) {
                return Container(
                  height: 98,
                  width: 98,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(Applist.Portfolioimage[index + 3]),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
