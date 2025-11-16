import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/jobs/apply_job_screen.dart';

class JobsDetalis extends StatefulWidget {
  JobsDetalis({super.key});

  @override
  State<JobsDetalis> createState() => _JobsDetalisState();
}

class _JobsDetalisState extends State<JobsDetalis>
    with SingleTickerProviderStateMixin {
  List<String> jobtype = ["full time", "Design", "Junior"];
  late TabController controller;
  @override
  void initState() {
    // ✅ void مهمة!
    super.initState();
    controller = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 350,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white),
                ),
                Positioned(
                  top: 16,
                  left: 18,
                  child: Icon(Icons.arrow_back_ios, color: Colors.grey),
                ),
                Positioned(
                  top: 16,
                  right: 18,
                  child: Icon(Icons.bookmark_add, color: Colors.grey),
                ),
                Positioned(
                  right: 0,
                  left: 0,
                  top: 20,
                  child: Column(
                    children: [
                      Image.asset(Images.jsExpres, scale: 2.3),
                      SizedBox(height: 21),
                      Text("Product Manager", style: Styles.poppinsSemiBold20),
                      SizedBox(height: 10),
                      Text("Beats", style: Styles.PoppinsRegular15),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(jobtype.length, (index) {
                          return Container(
                            alignment: Alignment.center,
                            height: 35,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Appcolors.textfiled,
                            ),
                            child: Text(
                              jobtype[index],
                              style: TextStyle(color: Colors.black),
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            "\$180,00/year",
                            style: Styles.poppinsSemiBold16,
                          ),
                          Text("Seattle, USA", style: Styles.poppinsSemiBold16),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            TabBar(
              controller: controller,
              tabAlignment: TabAlignment.start,
              labelColor: Colors.black,
              dividerColor: Colors.transparent,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Appcolors.primarycolor,
              isScrollable: true,
              tabs: [
                Tab(text: "Description"),
                Tab(text: "Requirement"),
                Tab(text: "About"),
                Tab(text: "Reviews"),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: controller,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "We are looking for a Product Manager to join our team. The Product Manager will be responsible for overseeing the development and launch of new products, as well as managing existing products. The ideal candidate will have experience in product management, strong leadership skills, and the ability to work collaboratively with cross-functional teams.",
                      style: Styles.PoppinsRegular15.copyWith(height: 1.5),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "Bachelor's degree in Business, Marketing, or related field\n3+ years of experience in product management\nStrong leadership and communication skills\nAbility to work collaboratively with cross-functional teams\nExperience with Agile methodologies is a plus",
                      style: Styles.PoppinsRegular15.copyWith(height: 1.5),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "Beats by Dre is a subsidiary of Apple Inc. that designs and manufactures audio products, including headphones, earphones, and speakers. The company was founded in 2006 by Dr. Dre and Jimmy Iovine and has since become a leading brand in the audio industry.",
                      style: Styles.PoppinsRegular15.copyWith(height: 1.5),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "John Doe - ★★★★☆\nGreat company to work for! The team is supportive and the projects are exciting.\n\nJane Smith - ★★★★★\nI love working at Beats! The culture is amazing and there are plenty of opportunities for growth.\n\nMike Johnson - ★★★☆☆\nThe work can be challenging at times, but overall it's a good place to build your career.",
                      style: Styles.PoppinsRegular15.copyWith(height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(327, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: Appcolors.primarycolor,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ApplyJobScreen()),
                );
              },
              child: Text(
                "Apply Now ",
                style: Styles.poppinsmedium16.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
