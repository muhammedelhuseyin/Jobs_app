import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/home/widgets/stack_avatar.dart';
import 'package:Jobs_app/features/jobs/jobs_detalis.dart';

class SavedJobsScreen extends StatefulWidget {
  SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() => _SavedJobsScreenState();
}

class _SavedJobsScreenState extends State<SavedJobsScreen> {
  int sSelectedIndex = 0;

  List<String> fillters = ["All", "Design", "Developer", "Manager"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF1F4FF),
      appBar: AppBar(
        backgroundColor: Color(0xffF1F4FF),
        surfaceTintColor: Color(0xffF1F4FF),
        centerTitle: true,
        title: Text("Saved", style: Styles.poppinsSemiBold16),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: StackAvatar(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 34),
            Text(
              "You saved 48 Jobs 👍",
              style: Styles.poppinsbold24.copyWith(color: Colors.black),
            ),
            SizedBox(height: 34),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 16,
                children: List.generate(fillters.length, (index) {
                  return ChoiceChip(
                    selectedColor: Appcolors.primarycolor,
                    backgroundColor: Color(0xffF1F4FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(70),
                    ),
                    showCheckmark: false,
                    label: Text(
                      fillters[index],
                      style: Styles.PoppinsRegular15,
                    ),
                    labelStyle: TextStyle(
                      color: sSelectedIndex == index
                          ? Colors.white
                          : Colors.black,
                    ),
                    selected: sSelectedIndex == index,
                    onSelected: (value) {
                      setState(() {
                        sSelectedIndex = index;
                      });
                    },
                  );
                }),
              ),
            ),
            SizedBox(height: 36),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap:
                        () => // ✅ الحل الأفضل والأبسط:
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(builder: (_) => JobsDetalis()),
                        ),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 10, top: 10),
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      width: 367,
                      height: 140,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Image.asset(
                              Images.jsExpres,
                              width: 50,
                              height: 50,
                            ),
                            title: Text(
                              "Product Manager",
                              style: Styles.poppinsemiBold14,
                            ),
                            subtitle: Text(
                              "Beats",
                              style: Styles.PoppinsRegular15.copyWith(
                                fontSize: 13,
                              ),
                            ),
                            trailing: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "\$84,000/y",
                                  style: Styles.poppinsemiBold14,
                                ),
                                Text(
                                  "Florida, US",
                                  style: Styles.PoppinsRegular15.copyWith(
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 114,
                                height: 33,
                                decoration: BoxDecoration(
                                  color: Color(0xffFFEDED),
                                  borderRadius: BorderRadius.circular(52),
                                ),
                                child: Center(
                                  child: Text(
                                    "Closed",
                                    style: Styles.poppinsmedium14,
                                  ),
                                ),
                              ),
                              Text("Full-Time"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            //    SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}
