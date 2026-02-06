import 'package:cnattendance/provider/attendancereportprovider.dart';
import 'package:cnattendance/utils/app_color.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../model/employeeattendancereport.dart';
import '../../provider/themecontroller.dart';

class AttendanceDetailBottomSheet extends StatefulWidget {
  final String date;
  List<EmployeeAttendanceReport> attendances;

  AttendanceDetailBottomSheet(this.date, this.attendances);

  @override
  State<StatefulWidget> createState() => AttendanceDetailBottomSheetState();
}

class AttendanceDetailBottomSheetState
    extends State<AttendanceDetailBottomSheet> {
  @override
  Widget build(BuildContext context) {
    double workedHr = 0;
    double workingHr = widget.attendances.first.working_hours_min;

    for(var att in widget.attendances){
      workedHr = workedHr + att.worked_hours_min;
    }

    double extraTime = workingHr - workedHr;


    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;


    return Container(
      decoration: RadialDecoration(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SafeArea(
          child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${translate('attendance_screen.attendance_summary')}",
                style: TextStyle(
                    fontSize: 20,
                    color: textColor,
                    fontWeight: FontWeight.bold),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.close,
                    size: 20,
                    color: textColor,
                  )),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Status",
                  textAlign: TextAlign.start,
                  style: TextStyle(color: textColor, fontSize: 16),
                ),
              ),
              Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                color: AppColor.primary,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    widget.attendances.first.status,
                    textAlign: TextAlign.end,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
          Divider(color: textColor.withValues(alpha: .24),),
          Row(
            children: [
              Expanded(
                child: Text(
                  translate('attendance_screen.start_time'),
                  textAlign: TextAlign.start,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              Expanded(
                child: Text(
                  translate('attendance_screen.end_time'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              Expanded(
                child: Text(
                  translate('attendance_screen.worked_hours'),
                  textAlign: TextAlign.end,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ],
          ),
          ListView.builder(
            itemCount: widget.attendances.length,
            shrinkWrap: true,
            primary: false,
            itemBuilder: (context, index) {
              final attendance = widget.attendances[index];
              return Row(
                children: [
                  Expanded(
                    child: Text(
                      attendance.check_in,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      attendance.check_out,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      attendance.worked_hours,
                      textAlign: TextAlign.end,
                      style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Divider(
              color: textColor.withValues(alpha: .38),
              height: 5,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                translate('attendance_screen.worked_hours'),
                style: TextStyle(color: textColor, fontSize: 18),
              ),
              Text(
                convertMinutesToFormattedString(workedHr),
                style: TextStyle(color: textColor, fontSize: 18),
              ),
            ],
          ),
          if (extraTime.isNegative)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  translate('attendance_screen.overtime'),
                  style: TextStyle(color: textColor, fontSize: 16),
                ),
                Text(
                  "+${convertMinutesToFormattedString(extraTime)}",
                  style: TextStyle(color: Colors.green, fontSize: 16),
                ),
              ],
            ),
          if (!extraTime.isNegative)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  translate('attendance_screen.undertime'),
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Text(
                  "-${convertMinutesToFormattedString(extraTime)}",
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ],
            ),
        ],
      )),
    );
  }
}

String convertMinutesToFormattedString(double minutes) {
  int hours = (minutes / 60).floor();
  int remainingMinutes = (minutes % 60).round();
  return '${hours}h ${remainingMinutes}m';
}
