import 'package:flutter/material.dart';
import 'package:Jobs_app/core/theme/Colors.dart';
import 'package:Jobs_app/core/theme/styles.dart';

class CostumListTile extends StatelessWidget {
  const CostumListTile({
    super.key,
    required this.leading,
    required this.companies,
    required this.subtitle,
    required this.isRead,
    required this.trailing,
    required this.index,
  });

  final List<String> leading;
  final List<String> companies;
  final List<String> subtitle;
  final List<bool> isRead;
  final List<String> trailing;
  final int index;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(4),
      leading: Image.asset(leading[index], height: 50, width: 50),
      title: Text(companies[index], style: Styles.poppinsmedium16),
      subtitle: Text(
        subtitle[index],
        style: isRead[index] == true
            ? TextStyle(color: Colors.grey)
            : Styles.poppinsmedium14,
      ),
      trailing: Column(
        spacing: 6,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "11:20 AM",
            style: isRead[index] == true
                ? TextStyle(color: Colors.grey)
                : TextStyle(),
          ),
          isRead[index] == true
              ? SizedBox()
              : Container(
                  height: 18,
                  width: 12,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Appcolors.primarycolor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    trailing[index],
                    style: TextStyle(color: Colors.white),
                  ),
                ),
        ],
      ),
    );
  }
}
