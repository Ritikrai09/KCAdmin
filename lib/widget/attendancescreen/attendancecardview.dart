import 'package:cnattendance/model/employeeattendancereport.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:cnattendance/widget/profile/attendance_detail_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class AttendanceCardView extends StatelessWidget {
  final int index;
  final String grouped;
  final List<EmployeeAttendanceReport> attendances;

  AttendanceCardView(
    this.index,
    this.grouped,
    this.attendances,
  );

  @override
  Widget build(BuildContext context) {
    final color = attendances.first.status == "Present"
        ? Colors.green.withValues(alpha: .2)
        : attendances.first.status == "Leave"
            ? Colors.orange.withValues(alpha: .2)
            : attendances.first.status == "Absent"
                ? Colors.red.withValues(alpha: .2)
                : AppColor.primary.withValues(alpha: .2);

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      elevation: 0,
      color: color,
      shape: ButtonBorder(),
      child: GestureDetector(
        onTap: attendances.first.status == "Present"
            ? () {
                showModalBottomSheet(
                    context: context,
                    useRootNavigator: true,
                    isScrollControlled: true,
                    constraints: BoxConstraints(maxHeight: 300),
                    builder: (context) {
                      return AttendanceDetailBottomSheet(grouped, attendances);
                    });
              }
            : null,
        child: Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 0),
            child: Row(
              crossAxisAlignment: attendances.length == 1
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    child: Text(grouped,
                        style: TextStyle(fontSize: 15, color: textColor),
                        textAlign: TextAlign.center),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    child: Text(attendances.first.week_day,
                        style: TextStyle(
                            fontSize: 15,
                            color: textColor.withValues(alpha: .70)),
                        textAlign: TextAlign.center),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    itemCount: attendances.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3.0),
                        child: Row(
                          children: [
                            if (attendances[index].status == "Present")
                              Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Text(attendances[index].check_in,
                                        style: TextStyle(
                                            fontSize: 15, color: textColor),
                                        textAlign: TextAlign.center),
                                  )),
                            if (attendances[index].status == "Present")
                              Expanded(
                                  flex: 2,
                                  child: Container(
                                    child: Text(attendances[index].check_out,
                                        style: TextStyle(
                                            fontSize: 15, color: textColor),
                                        textAlign: TextAlign.center),
                                  )),
                            if (attendances[index].status != "Present")
                              Expanded(
                                  flex: 5,
                                  child: Container(
                                    child: Text(attendances[index].status,
                                        style: TextStyle(
                                            fontSize: 15, color: textColor),
                                        textAlign: TextAlign.center),
                                  )),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                    flex: 1,
                    child: Icon(
                      Icons.remove_red_eye,
                      color: attendances.first.status == "Present"
                          ? textColor
                          : Colors.transparent,
                      size: 20,
                    )),
              ],
            )),
      ),
    );
  }
}
