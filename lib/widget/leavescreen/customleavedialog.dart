import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hexcolor/hexcolor.dart';

class CustomLeaveDialog extends StatelessWidget {
  final String leaveType;
  final String startDate;
  final String endDate;
  final String reason;

  CustomLeaveDialog(this.leaveType, this.startDate, this.endDate, this.reason);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(
              "assets/icons/calendar.png",
              width: 80,
              height: 80,
            ),
          ),
          Text(
            textAlign: TextAlign.start,
            "Request Summary",
            style: TextStyle(
                fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.receipt,
                color: Colors.grey,
                size: 16,
              ),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: Text(
                  textAlign: TextAlign.start,
                  "Type:",
                  style: TextStyle(fontSize: 15, color: Colors.black54),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  textAlign: TextAlign.end,
                  leaveType,
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.calendar_month,
                color: Colors.grey,
                size: 16,
              ),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: Text(
                  textAlign: TextAlign.start,
                  leaveType == "Time Leave" ? "Start Time" : "Start Date:",
                  style: TextStyle(fontSize: 15, color: Colors.black54),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  textAlign: TextAlign.end,
                  startDate,
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                Icons.calendar_month,
                color: Colors.grey,
                size: 16,
              ),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: Text(
                  textAlign: TextAlign.start,
                  leaveType == "Time Leave" ? "End Time" : "End Date:",
                  style: TextStyle(fontSize: 15, color: Colors.black54),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  textAlign: TextAlign.end,
                  endDate,
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.event_note_outlined,
                color: Colors.grey,
                size: 16,
              ),
              SizedBox(
                width: 5,
              ),
              Expanded(
                child: Text(
                  textAlign: TextAlign.start,
                  "Reason:",
                  style: TextStyle(fontSize: 15, color: Colors.black54),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  textAlign: TextAlign.end,
                  reason,
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            child: ElevatedButton(
                style: TextButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: ButtonBorder()),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Text(translate('common.close'),
                      style: TextStyle(color: Colors.white)),
                )),
          )
        ],
      ),
    );
  }
}
