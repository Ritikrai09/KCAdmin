import 'package:cnattendance/provider/profileprovider.dart';
import 'package:cnattendance/utils/app_color.dart';
import 'package:cnattendance/screen/profile/employeeidscreen.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import '../../screen/profile/editprofilescreen.dart';

class Heading extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => HeadingState();
}

class HeadingState extends State<Heading> {
  @override
  Widget build(BuildContext context) {
    bool isLoading = false;

    final provider = Provider.of<ProfileProvider>(context, listen: false);
    final profile = Provider.of<ProfileProvider>(context).profile;
    final isProfileLoading =
        Provider.of<ProfileProvider>(context, listen: true).profile;


    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return WillPopScope(
      onWillPop: () async {
        return !isLoading;
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10)),
                child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(profile.avatar))),
                    alignment: Alignment.bottomCenter)),
            SizedBox(
              width: 15,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 5,
                  children: [
                    Text(
                      profile.username,
                      style: TextStyle(color: textColor.withValues(alpha: .70), fontSize: 12),
                    ),
                    if (profile.card_html.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          Get.to(EmployeeIdScreen(profile.card_html));
                        },
                        child: Card(
                          shape: ButtonBorder(),
                          elevation: 0,
                          color: AppColor.primary,
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8.0, vertical: 2.0),
                            child: Text(
                              "ID Card",
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Text(
                  profile.name,
                  style: TextStyle(color: textColor, fontSize: 18),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 0),
                  child: Text(
                    profile.email,
                    style: TextStyle(color: textColor, fontSize: 12),
                  ),
                ),
                IgnorePointer(
                  ignoring: isProfileLoading.phone == "" ? true : false,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context)
                          .pushNamed(EditProfileScreen.routeName);
                    },
                    child: Card(
                      margin: EdgeInsets.only(top: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10)),
                      ),
                      color: AppColor.primary,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          translate('edit_profile_screen.edit_profile'),
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
