import 'package:cnattendance/provider/prefprovider.dart';
import 'package:cnattendance/provider/themecontroller.dart';
import 'package:cnattendance/screen/dashboard/homescreen.dart';
import 'package:cnattendance/screen/dashboard/leavescreen.dart';
import 'package:cnattendance/screen/dashboard/attendancescreen.dart';
import 'package:cnattendance/screen/dashboard/morescreen.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:hexcolor/hexcolor.dart';

class DashboardScreen extends StatefulWidget {
  static const String routeName = '/dashboard';

  @override
  State<StatefulWidget> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
  }

  ItemConfig getItemConfig(Icon icon, String title, ThemeColor theme) {
    return ItemConfig(
      icon: icon,
      activeColorSecondary:
          theme == ThemeColor.light ? Colors.black : Colors.white,
      activeForegroundColor:
          theme == ThemeColor.light ? Colors.black : Colors.white,
      inactiveBackgroundColor:
          theme == ThemeColor.light ? Colors.black26 : Colors.white30,
      inactiveForegroundColor:
          theme == ThemeColor.light ? Colors.black26 : Colors.white30,
      title: title,
    );
  }

  PersistentTabController _controller =
      PersistentTabController(initialIndex: 0);

  @override
  Widget build(BuildContext context) {
    final prefProvider = Provider.of<PrefProvider>(context);
    final theme = context.watch<ThemeController>().theme;

    if(theme == ThemeColor.light){
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      );
    }else{
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      );
    }

    prefProvider.getUser();
    return Scaffold(
      body: PersistentTabView(
        controller: _controller,
        backgroundColor: HexColor(theme == ThemeColor.custom
            ? radialBoxTheme
            : theme == ThemeColor.light
                ? "#FFFFFF"
                : "#000000"),
        handleAndroidBackButtonPress: true,
        // Default is true.
        resizeToAvoidBottomInset: true,
        // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
        stateManagement: true,
        popAllScreensOnTapOfSelectedTab: true,
        popActionScreens: PopActionScreensType.all,
        tabs: [
          PersistentTabConfig(
              screen: HomeScreen(_controller),
              item: getItemConfig(Icon(Icons.home_filled),
                  translate('dashboard_screen.home'), theme)),
          PersistentTabConfig(
              screen: LeaveScreen(),
              item: getItemConfig(Icon(Icons.sick),
                  translate('dashboard_screen.leave'), theme)),
          PersistentTabConfig(
              screen: AttendanceScreen(),
              item: getItemConfig(Icon(Icons.co_present_outlined),
                  translate('dashboard_screen.attendance'), theme)),
          PersistentTabConfig(
              screen: MoreScreen(),
              item: getItemConfig(
                  Icon(Icons.more), translate('dashboard_screen.more'), theme)),
        ],
        navBarBuilder: (NavBarConfig) {
          return Style9BottomNavBar(
            navBarConfig: NavBarConfig,
            navBarDecoration: NavBarDecoration(
                color: HexColor(theme == ThemeColor.custom
                    ? radialBoxTheme
                    : theme == ThemeColor.light
                        ? "#FFFFFF"
                        : "#000000")),
          );
        },
      ),
    );
  }
}
