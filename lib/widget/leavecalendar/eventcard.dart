import 'package:cnattendance/screen/eventscreen/eventdetailscreen.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../data/source/network/model/officecalendar/officecalendarresponse.dart';
import '../../model/event.dart' as Events;
import '../../provider/themecontroller.dart';

class Eventcard extends StatelessWidget {
  final int id;
  final String name;
  final String month;
  final String day;
  final String startTime;
  final String endTime;
  final Event event;
  final String weekday;
  final String weekdaynp;
  final bool isAd;
  final bool isPast;
  final bool isToday;

  Eventcard({
    required this.id,
    required this.name,
    required this.month,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.event,
    required this.weekdaynp,
    required this.weekday,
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
      color: isToday
          ? AppColor.primary.withValues(alpha: .2)
          : cardColor,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Get.to(EventDetailScreen(Events.Event(
              event.id,
              event.title,
              event.description,
              event.location,
              event.startDate,
              event.endDate,
              event.startTime,
              event.endTime,
              event.image,
              event.createdBy,
              event.creator,
              event.eventUsers,
              event.eventDepartments)));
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
                  ? AppColor.primary.withValues(alpha: .2)
                  : textColor.withValues(alpha: .12),
              child: Container(
                width: 55,
                height: 55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      day,
                      style: TextStyle(
                          color: isPast ? textColor.withValues(alpha: .60): textColor,
                          fontSize: 16),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: TextSizerPlus(month,
                          maxLines: 1,
                          style: TextStyle(
                              color: isPast ? textColor.withValues(alpha: .60): textColor)),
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
                          endTime,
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
