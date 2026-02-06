import 'package:cnattendance/data/source/network/model/meeting/MeetingDomain.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../provider/themecontroller.dart';
import '../../screen/profile/meetingdetailscreen.dart';

class Meetingcard extends StatelessWidget {
  final int id;
  final String weekday;
  final String weekdaynp;
  final String name;
  final String month;
  final String day;
  final String venue;
  final String startTime;
  final MeetingDomain meeting;
  final bool isAd;
  final bool isPast;
  final bool isToday;

  Meetingcard({
    required this.id,
    required this.weekday,
    required this.weekdaynp,
    required this.name,
    required this.month,
    required this.day,
    required this.startTime,
    required this.venue,
    required this.meeting,
    required this.isAd,
    required this.isPast,
    required this.isToday,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return Card(
      shape: ButtonBorder(),
      elevation: 0,
      color: isToday ? Colors.orange.withValues(alpha: .2) : cardColor,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Get.to(MeetingDetailScreen(), arguments: {"meeting": meeting});
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadiusGeometry.only(topLeft: Radius.circular(8))),
              margin: EdgeInsets.zero,
              elevation: 0,
              color: isToday
                  ? Colors.orange.withValues(alpha: .2)
                  : cardColor,
              child: Container(
                width: 55,
                height: 55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      day,
                      style: TextStyle(
                          color: isPast ? textColor.withValues(alpha: .60) : textColor,
                          fontSize: 16),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: TextSizerPlus(month,
                          maxLines: 1,
                          style: TextStyle(
                              color: isPast ? textColor.withValues(alpha: .60) : textColor)),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      softWrap: true,
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: isPast ? textColor.withValues(alpha: .60): textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Text(
                          softWrap: true,
                          startTime,
                          style: TextStyle(
                              color: isPast ? textColor.withValues(alpha: .60): textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.normal),
                        ),
                        Text(
                          softWrap: true,
                          " - ",
                          style: TextStyle(
                              color: isPast ? textColor.withValues(alpha: .60): textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.normal),
                        ),
                        Text(
                          softWrap: true,
                          venue,
                          style: TextStyle(
                              color: isPast ? textColor.withValues(alpha: .60): textColor,
                              fontSize: 12,
                              fontWeight: FontWeight.normal),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.only(
                      bottomRight: Radius.circular(8))),
              margin: EdgeInsets.zero,
              elevation: 0,
              color: cardColor,
              child: Container(
                width: 55,
                height: 55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      weekday,
                      style: TextStyle(
                          color: isPast ? textColor.withValues(alpha: .60): textColor,
                          fontSize: 12),
                    ),
                    if (!isAd)
                      Text(
                        weekdaynp,
                        style: TextStyle(
                            color: isPast ? textColor.withValues(alpha: .60): textColor,
                            fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
