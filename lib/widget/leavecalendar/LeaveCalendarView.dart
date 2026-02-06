import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';
import 'package:nepali_english_calendar/nepali_english_calendar.dart';
import 'package:provider/provider.dart';
import 'package:nepali_utils/nepali_utils.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../provider/themecontroller.dart';

class LeaveCalendarView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(10),
        child: Obx(
          () => model.isAd.value
              ? englishCalendar(model, cardColor, textColor)
              : nepaliCalendar(model, cardColor, textColor),
        ));
  }

  TableCalendar englishCalendar(
      LeaveCalendarController model, Color cardColor, Color textColor) {
    return TableCalendar(
      daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle:
              TextStyle(color: textColor, fontWeight: FontWeight.bold),
          weekendStyle:
              TextStyle(color: textColor, fontWeight: FontWeight.bold)),
      headerStyle: HeaderStyle(
          titleTextStyle: TextStyle(color: textColor),
          formatButtonTextStyle: TextStyle(
            color: Colors.transparent,
          ),
          formatButtonDecoration: BoxDecoration(color: Colors.transparent),
          leftChevronIcon: Icon(
            Icons.arrow_left,
            color: textColor,
          ),
          rightChevronIcon: Icon(
            Icons.arrow_right,
            color: textColor,
          )),
      calendarStyle: CalendarStyle(
          defaultTextStyle: TextStyle(color: textColor),
          weekendTextStyle: TextStyle(color: textColor),
          markerDecoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(Radius.circular(20)))),
      currentDay: model.current.value,
      firstDay:
          DateTime.utc(model.current.value.year, model.currentMonth.value, 01),
      lastDay: DateTime.utc(model.current.value.add(Duration(days: 60)).year,
          model.nextMonth.value, 30),
      focusedDay: model.selected.value,
      selectedDayPredicate: (day) {
        return isSameDay(model.selected.value, day);
      },
      onDaySelected: (selectedDay, focusedDay) {
        model.getCalendarForDate(selectedDay);
      },
    );
  }

  Stack nepaliCalendar(
      LeaveCalendarController model, Color cardColor, Color textColor) {
    return Stack(
      children: [
        NepaliCalendar(
          initialCalendarMode: DatePickerMode.day,
          language: NepaliUtils(),
          monthYearPickerStyle: TextStyle(
              color: textColor, fontWeight: FontWeight.bold, fontSize: 24),
          //Color to left right button
          rightLeftButtonColor: AppColor.primary,
          //Styles to Week Row
          weekHeaderStyle: TextStyle(
              color: textColor, fontWeight: FontWeight.bold, fontSize: 15),
          firstDate: NepaliDateTime(
              NepaliDateTime.now().year, NepaliDateTime.now().month),
          lastDate: NepaliDateTime(
              NepaliDateTime.now().year, NepaliDateTime.now().month, 32),
          onDateChanged: (date) {
            model.getCalendarForDate(date.toDateTime());
          },
          dayBuilder: (dayToBuild) {
            var inputDate = dayToBuild;
            var currentDate = NepaliDateTime(
              NepaliDateTime.now().year,
              NepaliDateTime.now().month,
              NepaliDateTime.now().day,
            );

            return Stack(
              children: <Widget>[
                Center(
                  child: Text(
                    NepaliUtils().language == Language.english
                        ? '${dayToBuild.day}'
                        : NepaliUnicode.convert('${dayToBuild.day}'),
                    style: TextStyle(
                        color: currentDate.microsecondsSinceEpoch ==
                                inputDate.microsecondsSinceEpoch
                            ? Colors.white
                            : textColor.withValues(alpha: .70)),
                  ),
                ),
              ],
            );
          },
          selectedDayDecoration: BoxDecoration(
            color: AppColor.primary,
            shape: BoxShape.circle,
          ),
          todayDecoration: BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
          ),
          initialDate: model.selected.value.toNepaliDateTime(),
        ),
        Container(
          height: 60,
          width: Get.size.width,
          color: Colors.transparent,
        ),
      ],
    );
  }
}
