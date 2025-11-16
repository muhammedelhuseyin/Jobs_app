import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/helper/lists.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/auth/login/widgets/login_bottom.dart';

class ResumePortfolioScreen extends StatelessWidget {
  const ResumePortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffFAFAFD),
        surfaceTintColor: Color(0xffFAFAFD),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined),
        ),
        title: Text(
          "Resume & Portfolio",
          style: Styles.poppinsSemiBold16.copyWith(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              "Skip",
              style: Styles.poppinsemiBold14.copyWith(
                color: Appcolors.primarycolor,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Color(0xffFAFAFD),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 32),
              Text("Resume or CV", style: Styles.poppinsSemiBold16),
              SizedBox(height: 24),
              DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  padding: EdgeInsets.all(40),
                  dashPattern: [5, 8],
                  strokeWidth: 1,
                  color: Appcolors.primarycolor,
                  radius: Radius.circular(12),
                ),
                child: Column(
                  spacing: 32,
                  children: [
                    Text(
                      """Upload your CV or Resume and use it when you apply for jobs""",
                      style: Styles.poppinsmedium14,
                      textAlign: TextAlign.center,
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: 263,
                          height: 73,
                          decoration: BoxDecoration(
                            color: Color(0xffF2F2F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Image.asset(Images.pdf_icon, scale: 4),
                            title: Text(
                              "Muhammed_el_husseyin_cv.pdf",
                              style: Styles.poppinsmedium14,
                            ),
                            subtitle: Text(
                              "82.5KB",
                              style: Styles.PoppinsRegular15.copyWith(
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: -3,
                          top: -9,
                          child: Container(
                            alignment: Alignment.center,
                            // height: 20,
                            // width: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Icon(Icons.close, size: 18),
                          ),
                        ),
                      ],
                    ),

                    loginBotton(buttonText: 'Add More', onPressed: () {}),
                  ],
                ),
              ),
              SizedBox(height: 50),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Portfolio ",
                      style: Styles.poppinsSemiBold16.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: "(Optional)",
                      style: Styles.poppinsSemiBold16.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(2, (index) {
                  return OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(146, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      Applist.resumecontainer[index],
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(2, (index) {
                  return OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(146, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      Applist.resumecontainer[index + 2],
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  );
                }),
              ),
              SizedBox(height: 40),
              loginBotton(buttonText: 'Save', onPressed: () {}),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
