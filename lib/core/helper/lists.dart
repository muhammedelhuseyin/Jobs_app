import 'package:flutter/cupertino.dart';
import 'package:Jobs_app/features/ResumePortfolio/Resume_Portfolio.dart';
import 'package:Jobs_app/features/Settings/settings_screen.dart';
import 'package:Jobs_app/features/profile_info/profile_info_screen.dart';
import 'package:Jobs_app/features/search/models/job_model.dart';

class Applist {
  static List<String> drawerlist = [
    "assets/images/c1.png",
    "assets/images/c2.png",
    "assets/images/c3.png",
    "assets/images/c4.png",
    "assets/images/c5.png",
    "assets/images/c6.png",
    "assets/images/c7.png",
    "assets/images/c8.png",
  ];

  static List<String> drawertext = [
    "Personal Info",
    "Applications",
    "Proposals",
    "Resumes",
    "Portfolio",
    "Cover Letters",
    "Settings",
    "Logout",
  ];

  static List<Widget> pages = [
    ProfileInfoScreen(),
    ProfileInfoScreen(),
    ProfileInfoScreen(),
    ResumePortfolioScreen(),
    ResumePortfolioScreen(),
    ResumePortfolioScreen(),
    SettingsScreen(),
    SettingsScreen(),
  ];

  static List<String> profileinfotitile = ["24", "11", "7"];

  static List<String> profileinfosubtitle = ["Applied", "Reviwed", "Interview"];
  static List<String> Portfolioimage = [
    "assets/images/image 12.png",
    "assets/images/image 13.png",
    "assets/images/image 14.png",
    "assets/images/image 15.png",
    "assets/images/image 16.png",
    "assets/images/image 17.png",
  ];

  static List<String> resumecontainer = [
    "Portfolio Link",
    "Add Slide",
    "Add PDF",
    "Add Photos ",
  ];

  static List<String> settingsicon = [
    "assets/images/ProfileVisibility.png",
    "assets/images/Notification.png",
    "assets/images/ChangePassword.png",
    "assets/images/Language.png",
    "assets/images/Theme.png",
    "assets/images/DeleteAccount.png",
    "assets/images/Privacy (2).png",
    "assets/images/Termsandconditions.png",
    "assets/images/HelpCenter.png",
    "assets/images/Support.png",
    "assets/images/About.png",
  ];
  static List<String> settingstitle = [
    "Profile Visibility",
    "Notification",
    "Change Password",
    "Language",
    "Theme",
    "Delete Account",
    "Privacy",
    "Terms and conditions",
    "Help Center",
    "Support",
    "About",
  ];

  static final List<Job> jobs = [
    Job(
      title: "Mobile App Developer",
      subtitle: "Google",
      salary: "\$110,000/y",
      location: "California, US",
      leading: "assets/images/Google.png",
    ),
    Job(
      title: "Web Developer",
      subtitle: "Microsoft",
      salary: "\$102,000/y",
      location: "Seattle, US",
      leading: "assets/images/microsof.png",
    ),
    Job(
      title: "Frontend Developer",
      subtitle: "Amazon",
      salary: "\$98,000/y",
      location: "Texas, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Backend Engineer",
      subtitle: "Netflix",
      salary: "\$120,000/y",
      location: "Los Angeles, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Flutter Developer",
      subtitle: "Airbnb",
      salary: "\$95,000/y",
      location: "San Francisco, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "React Developer",
      subtitle: "Facebook",
      salary: "\$108,000/y",
      location: "New York, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Full Stack Developer",
      subtitle: "Twitter",
      salary: "\$105,000/y",
      location: "London, UK",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Software Engineer",
      subtitle: "Tesla",
      salary: "\$115,000/y",
      location: "Austin, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "iOS Developer",
      subtitle: "Apple",
      salary: "\$125,000/y",
      location: "Cupertino, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Android Developer",
      subtitle: "Samsung",
      salary: "\$100,000/y",
      location: "Seoul, KR",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "AI Engineer",
      subtitle: "OpenAI",
      salary: "\$140,000/y",
      location: "San Francisco, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Data Scientist",
      subtitle: "IBM",
      salary: "\$130,000/y",
      location: "New York, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "DevOps Engineer",
      subtitle: "DigitalOcean",
      salary: "\$112,000/y",
      location: "Toronto, CA",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Database Developer",
      subtitle: "Oracle",
      salary: "\$118,000/y",
      location: "Boston, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Cybersecurity Engineer",
      subtitle: "Cisco",
      salary: "\$122,000/y",
      location: "California, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Machine Learning Engineer",
      subtitle: "NVIDIA",
      salary: "\$135,000/y",
      location: "Austin, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Game Developer",
      subtitle: "Epic Games",
      salary: "\$97,000/y",
      location: "North Carolina, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Software Tester",
      subtitle: "Intel",
      salary: "\$90,000/y",
      location: "Oregon, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "Cloud Engineer",
      subtitle: "AWS",
      salary: "\$125,000/y",
      location: "Virginia, US",
      leading: "assets/images/hp.png",
    ),
    Job(
      title: "IT Support Engineer",
      subtitle: "HP",
      salary: "\$88,000/y",
      location: "California, US",
      leading: "assets/images/hp.png",
    ),
  ];
}
