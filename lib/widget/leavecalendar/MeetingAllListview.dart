import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:cnattendance/widget/meeting/meetingcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

import 'birthdaycard.dart';
import 'eventcard.dart';
import 'meetingcard.dart';

class MeetingAllListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    return Obx(
      () => model.meetingList.isNotEmpty
          ? ListView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: model.meetingList.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final event = model.meetingList[index];
            return Meetingcard(
                id: event.id,
                isAd: model.isAd.value,
                weekdaynp: DateFormat("EEE", 'ne_NP').format(event.meetingDateAd),
                weekday: DateFormat("EEE").format(event.meetingDateAd),
                name: event.title,
                startTime: event.meetingStartTime,
                venue: event.venue,
                meeting: event,
                isPast: event.meetingDateAd.isBefore(DateTime.now()),
                isToday: event.meetingDateAd.isAtSameMomentAs(DateTime.now()),
                month: model.isAd.value
                    ? DateFormat("MMM").format(event.meetingDateAd)
                    : NepaliDateFormat("MMM").format(
                    event.meetingDateAd.toNepaliDateTime()),
                day: model.isAd.value
                    ? DateFormat("dd").format(event.meetingDateAd)
                    : NepaliDateFormat("dd").format(
                    event.meetingDateAd.toNepaliDateTime()));
          })
          : SizedBox.shrink(),
    );
  }
}
