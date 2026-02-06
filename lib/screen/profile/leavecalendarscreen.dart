import 'package:cnattendance/provider/leavecalendarcontroller.dart';
import 'package:cnattendance/widget/leavecalendar/BirthdayListview.dart';
import 'package:cnattendance/widget/leavecalendar/HolidayListview.dart';
import 'package:cnattendance/widget/leavecalendar/LeaveCalendarView.dart';
import 'package:cnattendance/widget/leavecalendar/LeaveListview.dart';
import 'package:cnattendance/widget/leavecalendar/MeetingListview.dart';
import 'package:cnattendance/widget/leavecalendar/TrainingListview.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:focus_detector/focus_detector.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import '../../widget/leavecalendar/BirthdayAllListview.dart';
import '../../widget/leavecalendar/EventAllListview.dart';
import '../../widget/leavecalendar/EventListview.dart';
import '../../widget/leavecalendar/HolidayAllListview.dart';
import '../../widget/leavecalendar/LeaveAllListview.dart';
import '../../widget/leavecalendar/MeetingAllListview.dart';
import '../../widget/leavecalendar/TrainingAllListview.dart';

class LeaveCalendarScreen extends StatelessWidget {
  final List<String> titles = [
    "Holiday",
    "Leave",
    "Birthday",
    "Meeting",
    "Event",
    "Training",
  ];

  final widgets = [
    HolidayAllListView(),
    LeaveAllListView(),
    BirthdayAllListView(),
    MeetingAllListView(),
    EventAllListView(),
    TrainingAllListView(),
  ];

  @override
  Widget build(BuildContext context) {
    final model = Get.put(LeaveCalendarController());
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(translate('leave_calendar_screen.leave_calendar'),
              style: TextStyle(color: textColor)),
          iconTheme: IconThemeData(color: textColor),
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: FocusDetector(
          onFocusGained: () {
            model.getOfficeCalendar();
          },
          child: DefaultTabController(
            length: titles.length,
            child: SafeArea(
              child: Obx(
                () => RefreshIndicator(
                  triggerMode: RefreshIndicatorTriggerMode.anywhere,
                  onRefresh: () async {
                    await model.getOfficeCalendar();
                  },
                  child: SingleChildScrollView(
                      physics: ClampingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeaveCalendarView(),
                          if (model.clickedDate.value != null)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 24.0),
                              child: Row(
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.calendar_month,
                                    color: textColor,
                                    size: 18,
                                  ),
                                  Expanded(
                                    child: Text(
                                      model.current.value ==
                                              model.selected.value
                                          ? "Today"
                                          : model.clickedDate.value!,
                                      style: TextStyle(
                                          fontSize: 18, color: textColor),
                                    ),
                                  ),
                                  if (model.current.value !=
                                      model.selected.value)
                                    GestureDetector(
                                      onTap: () {
                                        model.onResetValue();
                                      },
                                      child: Icon(
                                        Icons.close,
                                        size: 18,
                                        color: textColor,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          if (model.clickedDate.value != null)
                            SizedBox(
                              height: 8,
                            ),
                          if (model.filtertimeLeaveList.isEmpty &&
                              model.filterleaveList.isEmpty &&
                              model.filterbirthdayList.isEmpty &&
                              model.filtermeetingList.isEmpty &&
                              model.filtertraningList.isEmpty &&
                              model.filtereventList.isEmpty &&
                              model.filterholidayList.isEmpty)
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(40.0),
                                child: Text(
                                  "No Data Found",
                                  style: TextStyle(color: textColor),
                                ),
                              ),
                            ),
                          MeetingListView(),
                          EventListView(),
                          TrainingListView(),
                          LeaveListView(),
                          BirthdayListView(),
                          HolidayListView(),
                          if (
                              model.leaveList.isNotEmpty ||
                              model.birthdayList.isNotEmpty ||
                              model.meetingList.isNotEmpty ||
                              model.traningList.isNotEmpty ||
                              model.eventList.isNotEmpty ||
                              model.holidayList.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 15.0),
                                child: Divider(
                                  height: 5,
                                  color: textColor.withValues(alpha: .54),
                                  endIndent: 25,
                                  indent: 25,
                                  thickness: 2,
                                ),
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 22.0),
                                child: Text(
                                  "All Data",
                                  style: TextStyle(
                                      color: textColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Container(
                                height: 40,
                                margin:
                                const EdgeInsets.symmetric(horizontal: 22.0,vertical: 8),
                                child: TabBar(
                                  dividerColor: Colors.transparent,
                                  indicator: BoxDecoration(
                                      color: AppColor.primary,
                                      borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(10),
                                          bottomLeft: Radius.circular(10))),
                                  labelPadding: EdgeInsets.symmetric(horizontal: 2),
                                  padding: EdgeInsets.zero,
                                  dividerHeight: 0,
                                  labelColor: Colors.white,
                                  unselectedLabelColor: textColor,
                                  tabAlignment: TabAlignment.start,
                                  isScrollable: true,
                                  tabs: titles.map(
                                        (e) {
                                      return Tab(
                                          child: Container(
                                              padding: EdgeInsetsGeometry.symmetric(
                                                  horizontal: 20),
                                              child: Center(
                                                child: Text(
                                                  e,
                                                ),
                                              )));
                                    },
                                  ).toList(),
                                ),
                              ),
                              Container(
                                height: 500,
                                margin: EdgeInsets.symmetric(horizontal: 22),
                                child: TabBarView(
                                  children: widgets.map(
                                        (e) {
                                      return e;
                                    },
                                  ).toList(),
                                ),
                              )
                            ],
                          ),
                        ],
                      )),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
