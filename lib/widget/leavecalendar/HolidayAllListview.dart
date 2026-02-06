import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

import 'birthdaycard.dart';

class HolidayAllListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    return Obx(
      () => model.holidayList.isNotEmpty
          ? ListView.builder(
          primary: false,
          shrinkWrap: true,
          itemCount: model.holidayList.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final holiday = model.holidayList[index];
            return Holidaycard(
                id: holiday.id,
                name: holiday.event,
                desc: holiday.description,
                isPublicHoliday: holiday.isPublicHoliday,
                weekdaynp: DateFormat("EEE", 'ne_NP').format(holiday.eventDate),
                weekday: DateFormat("EEE").format(holiday.eventDate),
                isAd: model.isAd.value,
                isPast: holiday.eventDate.isBefore(DateTime.now()),
                isToday: holiday.eventDate.isAtSameMomentAs(DateTime.now()),
                month: model.isAd.value
                    ? DateFormat("MMM").format(holiday.eventDate)
                    : NepaliDateFormat("MMM").format(
                    holiday.eventDate.toNepaliDateTime()),
                day: model.isAd.value
                    ? DateFormat("dd").format(holiday.eventDate)
                    : NepaliDateFormat("dd").format(
                    holiday.eventDate.toNepaliDateTime()));
          })
          : SizedBox.shrink(),
    );
  }
}
