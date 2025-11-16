import "dart:io";
import "package:flutter/material.dart";
import "package:Jobs_app/core/helper/images.dart";
import "package:Jobs_app/core/theme/Colors.dart";
import "package:Jobs_app/core/theme/styles.dart";
import "package:Jobs_app/features/auth/login/widgets/login_bottom.dart";
import "package:Jobs_app/features/jobs/successful_screen.dart";
import 'package:file_picker/file_picker.dart';

class ApplyJobScreen extends StatefulWidget {
  ApplyJobScreen({super.key});

  @override
  State<ApplyJobScreen> createState() => _ApplyJobScreenState();
}

class _ApplyJobScreenState extends State<ApplyJobScreen> {
  List<String> profiles = ["M.EL HUSSEYİN", "A.KAZAN"];
  List<String> resumes = ["UI Designer", "Flutter Developer"];
  List<String> resumesname = ["M. EL HUSSEYİN", "A. KAZAN"];

  List<String> profileimage = [Images.avatar_image, Images.avatar_image];

  List<String> profilejob = ["Product Designer", "Flutter Developer"];

  int selectedProfile = 0;
  int selectedResume = 0;

  File? uploadedPdf;

  Future<void> uploadResume() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.first.path != null) {
      setState(() {
        uploadedPdf = File(result.files.single.path!);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("PDF uploaded: ${result.files.single.name}"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ), // أيقونة مخصصة
          onPressed: () {
            Navigator.pop(context); // وظيفة الرجوع
          },
        ),
        centerTitle: true,
        title: Text("Apply", style: Styles.poppinsSemiBold16),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Image.asset(Images.jsExpres, width: 50, height: 50),
                title: Text("Product Manager", style: Styles.poppinsemiBold14),
                subtitle: Text(
                  "Beats",
                  style: Styles.PoppinsRegular15.copyWith(fontSize: 13),
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("\$84,000/y", style: Styles.poppinsemiBold14),
                    Text(
                      "Florida, US",
                      style: Styles.PoppinsRegular15.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text("Select a profile", style: Styles.poppinsSemiBold16),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(profiles.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedProfile = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(15),
                      height: 155,
                      width: 155,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 24, // ارتفاع ثابت
                            alignment: Alignment.topRight,
                            child: selectedProfile == index
                                ? Image.asset(Images.circle_chek_icon, scale: 4)
                                : Icon(Icons.circle_outlined, size: 20),
                          ),
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(profileimage[index]),
                          ),
                          SizedBox(height: 8),
                          Text(profiles[index], style: Styles.poppinsemiBold14),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 8,
                            children: [
                              Text(
                                profilejob[index],
                                style: Styles.PoppinsRegular15.copyWith(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                              Image.asset(Images.chek_icon, scale: 3),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 32),
              Text("Select a resume", style: Styles.poppinsSemiBold16),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(resumes.length, (index) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedResume = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          width: 155,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              selectedResume == index
                                  ? Image.asset(
                                      Images.circle_chek_icon,
                                      scale: 4,
                                    )
                                  : Icon(Icons.circle_outlined),
                              Column(
                                spacing: 2,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(2),
                                    alignment: Alignment.center,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      color: Appcolors.primarycolor,
                                    ),
                                    child: Text(
                                      resumes[index],
                                      style: Styles.PoppinsRegular15.copyWith(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    resumesname[index],
                                    style: Styles.poppinsemiBold14.copyWith(
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              SizedBox(height: 40),
              Text("Cover Later (Optional)", style: Styles.poppinsSemiBold16),
              SizedBox(height: 16),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: TextField(
                      maxLines: 4,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        hintText: "Write a cover letter......",
                        hintStyle: Styles.PoppinsRegular15.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      uploadResume();
                    },
                    child: Container(
                      padding: EdgeInsets.all(16),

                      height: 110,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: uploadedPdf == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(Images.upload_icon, scale: 2.3),
                                Text(
                                  "Upload PDF",
                                  textAlign: TextAlign.center,
                                  style: Styles.poppinsmedium16.copyWith(
                                    fontSize: 15,
                                    color: Appcolors.primarycolor,
                                  ),
                                ),
                              ],
                            )
                          : SingleChildScrollView(
                              child: Column(
                                spacing: 10,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.picture_as_pdf,
                                    color: Colors.red,
                                    size: 40,
                                  ),
                                  Text(
                                    uploadedPdf!.path.split('/').last,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Styles.poppinsmedium16.copyWith(
                                      fontSize: 12,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 39),
              loginBotton(
                buttonText: 'Apply',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SuccessfulScreen()),
                  );
                },
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
