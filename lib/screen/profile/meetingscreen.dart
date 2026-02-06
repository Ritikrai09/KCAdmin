import 'package:cnattendance/provider/meetingcontroller.dart';
import 'package:cnattendance/widget/meeting/meetinglistview.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class MeetingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(MeetingController());

    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Text(translate('meeting_list_screen.meeting_detail'),style: TextStyle(color: textColor),),
          iconTheme: IconThemeData(color: textColor),
        ),
        body: RefreshIndicator(
            onRefresh: () {
              model.page = 1;
              return model.getMeetingList();
            },
            child: MeetingListView()),
      ),
    );
  }
}
