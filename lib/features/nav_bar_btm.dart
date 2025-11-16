import 'package:flutter/material.dart ';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/features/home/home_screen.dart';
import 'package:Jobs_app/features/massages/massages_screen.dart';
import 'package:Jobs_app/features/natfication/natfication_screen.dart';
import 'package:Jobs_app/features/savedJobs/saved_jobs_screen.dart';

class NavBarBtm extends StatefulWidget {
  const NavBarBtm({super.key});

  @override
  State<NavBarBtm> createState() => _NavBarBtmState();
}

class _NavBarBtmState extends State<NavBarBtm> {
  late PersistentTabController controller;
  @override
  void initState() {
    super.initState();
    controller = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    List<PersistentTabConfig> tabs = [
      PersistentTabConfig(
        screen: HomeScreen(),
        item: ItemConfig(
          icon: Image.asset(
            Images.Home_icon,
            height: 20,
            width: 24,
            color: controller.index == 0 ? Appcolors.primarycolor : Colors.grey,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: MassagesScreen(),
        item: ItemConfig(
          icon: Image.asset(
            Images.Massages_icon,
            height: 20,
            width: 24,
            color: controller.index == 1 ? Appcolors.primarycolor : Colors.grey,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: SavedJobsScreen(),
        item: ItemConfig(
          icon: Image.asset(
            Images.Saved_icon,
            height: 20,
            width: 24,
            color: controller.index == 2 ? Appcolors.primarycolor : Colors.grey,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: NatficationScreen(),
        item: ItemConfig(
          icon: Image.asset(
            Images.Category_icon,
            height: 20,
            width: 24,
            color: controller.index == 3 ? Appcolors.primarycolor : Colors.grey,
          ),
        ),
      ),
    ];
    return PersistentTabView(
      onTabChanged: (value) => setState(() {}),
      controller: controller,
      tabs: tabs,
      navBarBuilder: (NavBarConfig) {
        return Style10BottomNavBar(navBarConfig: NavBarConfig);
      },
    );
  }
}
