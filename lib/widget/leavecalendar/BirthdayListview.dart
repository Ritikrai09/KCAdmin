import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import 'birthdaycard.dart';

class BirthdayListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LeaveCalendarController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Obx(
      () => model.filterbirthdayList.isNotEmpty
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
                      "Birthdays",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  ListView.builder(
                      primary: false,
                      shrinkWrap: true,
                      itemCount: model.filterbirthdayList.length,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final birthday = model.filterbirthdayList[index];
                        return GestureDetector(
                            onTap: () {},
                            child: BirthdayCard(
                                id: birthday.id,
                                name: birthday.name,
                                weekdaynp:
                                    DateFormat("EEE", 'ne_NP').format(DateTime(
                                  DateTime.now().year,
                                  birthday.dob.month,
                                  birthday.dob.day,
                                )),
                                weekday: DateFormat("EEE").format(DateTime(
                                  DateTime.now().year,
                                  birthday.dob.month,
                                  birthday.dob.day,
                                )),
                                isAd: model.isAd.value,
                                month: model.isAd.value
                                    ? DateFormat("MMM").format(DateTime(
                                        DateTime.now().year,
                                        birthday.dob.month,
                                        birthday.dob.day,
                                      ))
                                    : NepaliDateFormat("MMM").format(DateTime(
                                        DateTime.now().year,
                                        birthday.dob.month,
                                        birthday.dob.day,
                                      ).toNepaliDateTime()),
                                day: model.isAd.value
                                    ? DateFormat("dd").format(DateTime(
                                        DateTime.now().year,
                                        birthday.dob.month,
                                        birthday.dob.day,
                                      ))
                                    : NepaliDateFormat("dd").format(DateTime(
                                        DateTime.now().year,
                                        birthday.dob.month,
                                        birthday.dob.day,
                                      ).toNepaliDateTime()),
                                image: birthday.avatar,
                                isPast: DateTime(
                                  DateTime.now().year,
                                  birthday.dob.month,
                                  birthday.dob.day,
                                ).isBefore(DateTime.now()),
                                isToday: DateTime(
                                  DateTime.now().year,
                                  birthday.dob.month,
                                  birthday.dob.day,
                                ).isAtSameMomentAs(DateTime.now()),
                                post: birthday.post));
                      }),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
