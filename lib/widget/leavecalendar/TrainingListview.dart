import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/holiday/holidaycard.dart';
import 'package:cnattendance/widget/leavecalendar/trainingcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import 'birthdaycard.dart';
import 'eventcard.dart';

class TrainingListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Obx(
      () => model.filtertraningList.isNotEmpty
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
                      "Training",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      itemCount: model.filtertraningList.length,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final event = model.filtertraningList[index];
                        return Trainingcard(
                            id: event.id,
                            name: event.trainingType,
                            startTime: event.startTime,
                            endTime: event.endTime,
                            training: event,
                            weekdaynp: DateFormat("EEE", 'ne_NP')
                                .format(event.startDateAd),
                            weekday:
                                DateFormat("EEE").format(event.startDateAd),
                            isAd: model.isAd.value,
                            isPast: isPast(event.startDateAd,
                                DateTime.tryParse(event.endDateAd)),
                            isToday: isTodayBetween(event.startDateAd,
                                DateTime.tryParse(event.endDateAd)),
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
