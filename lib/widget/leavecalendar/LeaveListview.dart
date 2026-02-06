import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/leavecalendar/leavelistcardview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class LeaveListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Obx(
      () => model.filterleaveList.isNotEmpty ||
              model.filtertimeLeaveList.isNotEmpty
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      "Leaves",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: model.filterleaveList.length,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final leave = model.filterleaveList[index];
                        return LeaveListCardView(
                            leave.leaveId.toString(),
                            leave.userName,
                            leave.userAvatar,
                            leave.post,
                            leave.leaveDays.toString(),
                            leave.leaveFrom,
                            leave.leaveTo,
                            model.isAd.value
                                ? DateFormat("MMM")
                                    .format(model.selected.value)
                                : NepaliDateFormat("MMM").format(
                                    (model.selected.value)
                                        .toNepaliDateTime()),
                            model.isAd.value
                                ? DateFormat("dd")
                                    .format(model.selected.value)
                                : NepaliDateFormat("dd").format(
                                    (model.selected.value)
                                        .toNepaliDateTime()),
                            model.isAd.value,
                            isPast(leave.leaveFromAd!, DateTime.tryParse(leave.leaveToAd!)??null),
                            isTodayBetween(leave.leaveFromAd!, DateTime.tryParse(leave.leaveToAd!)??null),
                            DateFormat("EEE", 'ne_NP')
                                .format(leave.leaveFromAd ?? DateTime.now()),
                            DateFormat("EEE")
                                .format(leave.leaveFromAd ?? DateTime.now()));
                      }),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
