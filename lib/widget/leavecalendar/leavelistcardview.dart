import 'package:cached_network_image/cached_network_image.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../provider/themecontroller.dart';

class LeaveListCardView extends StatelessWidget {
  final String id;
  final String name;
  final String avatar;
  final String post;
  final String leaveDays;
  final String? leaveDate;
  final String? leaveToDate;
  final String month;
  final String day;

  final String weekday;
  final String weekdaynp;
  final bool isAd;
  final bool isPast;
  final bool isToday;

  LeaveListCardView(
      this.id,
      this.name,
      this.avatar,
      this.post,
      this.leaveDays,
      this.leaveDate,
      this.leaveToDate,
      this.month,
      this.day,
      this.isAd,
      this.isPast,
      this.isToday,
      this.weekdaynp,
      this.weekday);

  @override
  Widget build(BuildContext context) {
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      color: isToday?Colors.red.withValues(alpha: .2):cardColor,
      elevation: 0,
      shape: ButtonBorder(),
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadiusGeometry.only(topLeft: Radius.circular(8))),
              margin: EdgeInsets.zero,
              elevation: 0,
              color: isToday?Colors.red.withValues(alpha: .2):cardColor,
              child: Container(
                width: 55,
                height: 55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      day,
                      style: TextStyle(color: isPast?textColor.withValues(alpha: .60): textColor, fontSize: 16),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: TextSizerPlus(month,
                          maxLines: 1, style: TextStyle(color: isPast?textColor.withValues(alpha: .60): textColor)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 15,
                        color: isPast?textColor.withValues(alpha: .60): textColor,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    post,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: textColor.withValues(alpha: .70)),
                  ),
                ],
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadiusGeometry.only(bottomRight: Radius.circular(8))),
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
                      style: TextStyle(color: isPast?textColor.withValues(alpha: .60): textColor, fontSize: 12),
                    ),
                    if(!isAd)
                      Text(
                        weekdaynp,
                        style: TextStyle(color: isPast?textColor.withValues(alpha: .60): textColor, fontSize: 12),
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
