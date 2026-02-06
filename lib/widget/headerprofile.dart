import 'package:cached_network_image/cached_network_image.dart';
import 'package:cnattendance/provider/prefprovider.dart';
import 'package:cnattendance/screen/profile/NotificationScreen.dart';
import 'package:cnattendance/screen/profile/leavecalendarscreen.dart';
import 'package:cnattendance/screen/profile/noticescreen.dart';
import 'package:cnattendance/screen/profile/profilescreen.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../provider/dashboardprovider.dart';
import '../provider/themecontroller.dart';
import 'customalertdialog.dart';

class HeaderProfile extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => HeaderState();
}

class HeaderState extends State<HeaderProfile> {
  Future<void> sendLocation() async {
    try {
      setState(() {
        EasyLoading.show(
            status: translate('loader.requesting'),
            maskType: EasyLoadingMaskType.black);
      });
      final response = await context.read<DashboardProvider>().onSendLocation();
      setState(() {
        EasyLoading.dismiss(animation: true);
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: CustomAlertDialog(response),
            );
          },
        );
      });
    } catch (e) {
      setState(() {
        EasyLoading.dismiss(animation: true);
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: CustomAlertDialog(e.toString()),
            );
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrefProvider>(context);
    final isEnabledLocation =
        context.watch<DashboardProvider>().isLocationEnabled;

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return GestureDetector(
      onTap: () {
        pushScreen(context,
            screen: ProfileScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.fade);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: CachedNetworkImage(
                imageUrl: provider.avatar,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Image.asset(
                    'assets/images/dummy_avatar.png',
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    translate('home_screen.hello_there'),
                    style: TextStyle(color: textColor, fontSize: 12),
                  ),
                  Text(
                    provider.fullname,
                    style: TextStyle(color: textColor, fontSize: 18),
                  ),
                  Text(
                    provider.userName,
                    style: TextStyle(color: textColor, fontSize: 12),
                  ),
                ],
              ),
            ),
            Spacer(),
            IconButton(
                onPressed: () {
                  pushScreen(context,
                      screen: LeaveCalendarScreen(),
                      withNavBar: false,
                      pageTransitionAnimation: PageTransitionAnimation.fade);
                },
                icon: Icon(
                  Icons.calendar_month,
                  color: textColor,
                )),
            PopupMenuButton<String>(
              iconColor: textColor,
              constraints: BoxConstraints(minWidth: 200),
              color: theme == ThemeColor.custom
                  ? HexColor(appTheme)
                  : theme == ThemeColor.light
                      ? HexColor("FFFFFF")
                      : HexColor("28282B"),
              onSelected: (String value) {
                switch (value) {
                  case "1":
                    pushScreen(context,
                        screen: NotificationScreen(),
                        withNavBar: false,
                        pageTransitionAnimation: PageTransitionAnimation.fade);
                    break;
                  case "4":
                    pushScreen(context,
                        screen: NoticeScreen(),
                        withNavBar: false,
                        pageTransitionAnimation: PageTransitionAnimation.fade);
                    break;
                  case "2":
                    pushScreen(context,
                        screen: LeaveCalendarScreen(),
                        withNavBar: false,
                        pageTransitionAnimation: PageTransitionAnimation.fade);
                    break;
                  case "3":
                    sendLocation();
                    break;
                }
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem(
                  value: '1',
                  child: Row(
                    spacing: 10,
                    children: [
                      Icon(
                        Icons.notifications_active_outlined,
                        color: textColor,
                      ),
                      Text(
                        'Notifications',
                        style: TextStyle(color: textColor),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: '4',
                  child: Row(
                    spacing: 10,
                    children: [
                      Icon(
                        Icons.notifications_active,
                        color: textColor,
                      ),
                      Text(
                        'Office Notices',
                        style: TextStyle(color: textColor),
                      ),
                    ],
                  ),
                ),
                if (isEnabledLocation)
                PopupMenuDivider(
                  endIndent: 15,
                  indent: 15,
                  color: textColor.withValues(alpha: .5),
                ),
                if (isEnabledLocation)
                  PopupMenuItem(
                    value: '3',
                    child: Row(
                      spacing: 10,
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: textColor,
                        ),
                        Text(
                          'Send Location',
                          style: TextStyle(color: textColor),
                        ),
                      ],
                    ),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
