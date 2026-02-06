import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import 'birthdaycard.dart';

class HolidayListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return Obx(
      () => model.filterholidayList.isNotEmpty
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
                      "Holidays",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      itemCount: model.filterholidayList.length,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final holiday = model.filterholidayList[index];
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
                      }),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
