import 'dart:async';
import 'dart:io';

import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/provider/themecontroller.dart';
import 'package:cnattendance/screen/auth/login_screen.dart';
import 'package:cnattendance/screen/dashboard/dashboard_screen.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => SplashState();
}

class SplashState extends State<SplashScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        context.read<ThemeController>().loadTheme();
        await Future.delayed(Duration(seconds: 1));
        Preferences preferences = Preferences();
        if (await preferences.getHardReset()) {
          preferences.clearPrefs();
          Navigator.popAndPushNamed(context, LoginScreen.routeName);
          preferences.saveHardReset(false);
        } else {
          if (await preferences.getToken() == '') {
            Navigator.popAndPushNamed(context, LoginScreen.routeName);
          } else {
            Navigator.popAndPushNamed(context, DashboardScreen.routeName);
          }
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final textColor = context.watch<ThemeController>().textColor;
    return Container(
      decoration: RadialDecoration(),
      child: Center(
          child: Image.asset(
        "assets/icons/logo_bnw.png",
        width: 120,
        height: 120,
        // color: textColor,
      )),
    );
  }
}
