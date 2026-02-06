import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:cnattendance/widget/leavecalendar/trainingcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

import '../../utils/constant.dart';
import 'birthdaycard.dart';
import 'eventcard.dart';

class TrainingAllListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    return Obx(
      () => model.traningList.isNotEmpty
          ? ListView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: model.traningList.length,
          padding: EdgeInsets.zero,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final event = model.traningList[index];
            return Trainingcard(
                id: event.id,
                name: event.trainingType,
                startTime: event.startTime,
                endTime: event.endTime,
                training: event,
                weekdaynp: DateFormat("EEE", 'ne_NP').format(event.startDateAd),
                weekday: DateFormat("EEE").format(event.startDateAd),
                isAd: model.isAd.value,
                isPast: isPast(event.startDateAd,
                    DateTime.tryParse(event.endDateAd)),
                isToday: isTodayBetween(event.startDateAd,
                    DateTime.tryParse(event.endDateAd)),
                month: model.isAd.value
                    ? DateFormat("MMM").format(event.startDateAd)
                    : NepaliDateFormat("MMM").format(
                    event.startDateAd.toNepaliDateTime()),
                day: model.isAd.value
                    ? DateFormat("dd").format(event.startDateAd)
                    : NepaliDateFormat("dd").format(
                    event.startDateAd.toNepaliDateTime()));
          })
          : SizedBox.shrink(),
    );
  }
}
