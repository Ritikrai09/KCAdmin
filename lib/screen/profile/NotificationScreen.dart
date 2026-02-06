import 'package:cnattendance/provider/notificationcontroller.dart';
import 'package:cnattendance/widget/notification/notificationlist.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class NotificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(NotificationController());
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 0,
            iconTheme: IconThemeData(color: textColor),
            backgroundColor: Colors.transparent,
            title: Text(translate('notification_screen.notifications'),
                style: TextStyle(color: textColor)),
          ),
          body: RefreshIndicator(
              onRefresh: () {
                model
                    .page = 1;
                return model.getNotification();
              },
              child: NotificationList())),
    );
  }
}
