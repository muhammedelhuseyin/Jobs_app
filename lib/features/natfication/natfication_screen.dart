import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class NatficationScreen extends StatelessWidget {
  NatficationScreen({super.key});
  List<String> leading = [
    "assets/images/image 91.png",
    "assets/images/image 92.png",
  ];
  List<String> title = [
    "want to take a final interview of you where head of HR will see you!",
    "want to contact with you in 24 hours with proper preparation ",
  ];
  List<String> subtitle = ["12 min ago", "47 min ago"];
  List<String> spans = ["Fiverr  ", "Macdonald  "];

  List<String> appleading = [
    "assets/images/image 93.png",
    "assets/images/image 94.png",
  ];
  List<String> apptitle = [
    "Your application is submitted soccessfully to",
    "reviewing your applicatin, cover letter and portfolio. All the best!",
  ];
  List<String> appsubtitle = ["3 hrs ago", "1 hrs ago"];
  List<String> appspams = [" BMW ", "Booking.com  "];
  List<String> appafterspam = ["You can check the status here.", ""];

  List<String> anterleading = [
    "assets/images/image 95.png",
    "assets/images/image 96.png",
  ];
  List<String> antertitle = [
    "Congratulations!",
    "Congratulations! You passed the first round on",
  ];
  List<String> antersubtitle = ["4 hrs ago", "6 hrs ago"];
  List<String> anterspam = [" Beats ", " Behance "];
  List<String> anterafterspam = [
    "liked your resume and want to take an interview of you",
    "Be prepare for next!g",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        title: Text("Natfication", style: Styles.poppinsSemiBold16),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("New activity", style: Styles.poppinsemiBold14),
              SizedBox(height: 16),
              SizedBox(
                height: (leading.length) * 125,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: leading.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                      leading: Image.asset(leading[index]),
                      title: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: spans[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                              text: title[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Row(
                          spacing: 8,
                          children: [
                            Text(subtitle[index]),
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Appcolors.primarycolor,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Applications", style: Styles.poppinsemiBold14),
                  Text(
                    "see all",
                    style: Styles.poppinsmedium14.copyWith(color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 16),
              SizedBox(
                height: (appleading.length) * 125,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: appleading.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                      leading: Image.asset(appleading[index]),
                      title: RichText(
                        text: TextSpan(
                          children: [
                            index == 0
                                ? TextSpan(
                                    text: apptitle[index],
                                    style: Styles.poppinsSemiBold16.copyWith(
                                      color: Colors.grey,
                                    ),
                                  )
                                : TextSpan(
                                    text: appspams[index],
                                    style: Styles.poppinsSemiBold16.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                            index == 0
                                ? TextSpan(
                                    text: appspams[index],
                                    style: Styles.poppinsSemiBold16.copyWith(
                                      color: Colors.black,
                                    ),
                                  )
                                : TextSpan(
                                    text: apptitle[index],
                                    style: Styles.poppinsSemiBold16.copyWith(
                                      color: Colors.grey,
                                    ),
                                  ),

                            TextSpan(
                              text: appafterspam[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Row(
                          spacing: 8,
                          children: [
                            Text(appsubtitle[index]),
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Appcolors.primarycolor,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Interview", style: Styles.poppinsemiBold14),
                  Text(
                    "see all",
                    style: Styles.poppinsmedium14.copyWith(color: Colors.grey),
                  ),
                ],
              ),

              SizedBox(height: 20),
              SizedBox(
                height: (anterleading.length) * 125,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: anterleading.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                      leading: Image.asset(anterleading[index]),
                      title: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: antertitle[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                            TextSpan(
                              text: anterspam[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                              text: anterafterspam[index],
                              style: Styles.poppinsSemiBold16.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Row(
                          spacing: 8,
                          children: [
                            Text(subtitle[index]),
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Appcolors.primarycolor,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
