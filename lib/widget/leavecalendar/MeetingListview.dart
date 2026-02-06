import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:cnattendance/widget/meeting/meetingcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import 'birthdaycard.dart';
import 'eventcard.dart';
import 'meetingcard.dart';

class MeetingListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Obx(
      () => model.filtermeetingList.isNotEmpty
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      "Meetings",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      itemCount: model.filtermeetingList.length,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final event = model.filtermeetingList[index];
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
                                ? DateFormat("MMM").format(model.selected.value)
                                : NepaliDateFormat("MMM").format(
                                model.selected.value.toNepaliDateTime()),
                            day: model.isAd.value
                                ? DateFormat("dd").format(model.selected.value)
                                : NepaliDateFormat("dd").format(
                                model.selected.value.toNepaliDateTime()));
                      }),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
