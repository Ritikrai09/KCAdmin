import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/leavecalendar/leavelistcardview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

class LeaveAllListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    return Obx(
      () => model.leaveList.isNotEmpty
          ? ListView.builder(
          primary: false,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: model.leaveList.length,
          itemBuilder: (context, index) {
            final leave = model.leaveList[index];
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
                    .format(leave.leaveFromAd ?? DateTime.now())
                    : NepaliDateFormat("MMM").format(
                    (leave.leaveFromAd ?? DateTime.now())
                        .toNepaliDateTime()),
                model.isAd.value
                    ? DateFormat("dd")
                    .format(leave.leaveFromAd ?? DateTime.now())
                    : NepaliDateFormat("dd").format(
                    (leave.leaveFromAd ?? DateTime.now())
                        .toNepaliDateTime()),
                model.isAd.value,
                isPast(leave.leaveFromAd!, DateTime.tryParse(leave.leaveToAd!)??null),
                isTodayBetween(leave.leaveFromAd!, DateTime.tryParse(leave.leaveToAd!)??null),
                DateFormat("EEE", 'ne_NP')
                    .format(leave.leaveFromAd ?? DateTime.now()),
                DateFormat("EEE")
                    .format(leave.leaveFromAd ?? DateTime.now()));
          })
          : SizedBox.shrink(),
    );
  }
}
