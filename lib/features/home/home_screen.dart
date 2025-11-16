import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/images.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/home/widgets/costum_drawer.dart';
import 'package:Jobs_app/features/home/widgets/costum_row_text.dart';
import 'package:Jobs_app/features/home/widgets/costum_search.dart';
import 'package:Jobs_app/features/home/widgets/stack_avatar.dart';
import 'package:Jobs_app/features/search/search_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  List<String> poptitle = ["Jr Executive", "Product Manager"];
  List<String> popsubtitle = ["Burger King", "Beats"];
  List<String> popleading = [Images.jsExpres, Images.brIcon];
  List<String> popprice = ["\$84,000/y", "\$96,000/y"];
  List<String> poplocaction = ["Los Angels, US", "Florida, US"];

  List<String> fetlogo = [Images.jsExpres, Images.spIcon];
  List<String> fettitle = ["Jr Executive", "Sr Developer"];
  List<String> fetsubtitle = ["Pinterest", "Spotify"];
  List<String> fetprice = ["\$96,000/y", "\$115,000/y"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Costum_drawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 28, left: 24, right: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome to Jobseek!",
                          style: Styles.poppinsmedium14.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          "Discover Jobs 🔥",
                          style: Styles.poppinsSemiBold22,
                        ),
                      ],
                    ),
                    StackAvatar(),
                  ],
                ),
                SizedBox(height: 44),
                CostumSearch(
                  onTap: () {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).push(MaterialPageRoute(builder: (_) => SearchScreen()));
                  },
                  readOnly: true,
                ),
                SizedBox(height: 40),
                CostumRowText(title: 'Featured Jobs', subtitle: 'See all'),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(fettitle.length, (index) {
                    return Container(
                      margin: EdgeInsets.only(right: 4),
                      width: 151,
                      height: 164,
                      decoration: BoxDecoration(
                        color: Appcolors.textfiled,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(fetlogo[index], height: 45, width: 45),
                          SizedBox(height: 3),
                          Text(fettitle[index], style: Styles.poppinsemiBold14),
                          Text(
                            fetsubtitle[index],
                            style: Styles.PoppinsRegular15.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          Text(fetprice[index], style: Styles.poppinsmedium14),
                        ],
                      ),
                    );
                  }),
                ),
                SizedBox(height: 40),
                CostumRowText(title: 'Popular Jobs', subtitle: 'See All'),
                SizedBox(height: 20),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: popsubtitle.length,
                  itemBuilder: (context, i) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 10),
                      width: 360,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Appcolors.textfiled,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        leading: Image.asset(
                          popleading[i],
                          width: 41,
                          height: 43,
                        ),
                        title: Text(
                          popsubtitle[i],
                          style: Styles.poppinsemiBold14,
                        ),
                        subtitle: Text(
                          popsubtitle[i],
                          style: Styles.PoppinsRegular15.copyWith(fontSize: 13),
                        ),
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(popprice[i], style: Styles.poppinsemiBold14),
                            Text(
                              poplocaction[i],
                              style: Styles.PoppinsRegular15.copyWith(
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
