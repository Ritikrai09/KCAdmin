import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../provider/themecontroller.dart';

class Holidaycard extends StatelessWidget {
  final int id;
  final String name;
  final String month;
  final String day;
  final String desc;
  final bool isPublicHoliday;

  final String weekday;
  final String weekdaynp;
  final bool isAd;
  final bool isPast;
  final bool isToday;

  Holidaycard(
      {required this.id,
      required this.name,
      required this.month,
      required this.day,
      required this.desc,
      required this.isPublicHoliday,
      this.weekday = "",
      this.weekdaynp = "",
      this.isAd = true,
      required this.isPast,
      this.isToday = false});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      shape: ButtonBorder(),
      elevation: 0,
      color: isToday ? AppColor.primary.withValues(alpha: .2) : cardColor,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Card(
            shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadiusGeometry.only(topLeft: Radius.circular(8))),
            margin: EdgeInsets.zero,
            elevation: 0,
            color: id == 0
                ? theme == ThemeColor.light
                    ? Colors.grey
                    : cardColor
                : isPublicHoliday
                    ? isPast
                        ? Colors.red.withValues(alpha: .60)
                        : Colors.red
                    : isPast
                        ? AppColor.primary.withValues(alpha: .60)
                        : AppColor.primary,
            child: Container(
              width: 55,
              height: 55,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    day,
                    style: TextStyle(
                        color: isPast
                            ? Colors.white.withValues(alpha: .60)
                            : Colors.white,
                        fontSize: 16),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: TextSizerPlus(month,
                        maxLines: 1,
                        style: TextStyle(
                            color: isPast
                                ? Colors.white.withValues(alpha: .60)
                                : Colors.white)),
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
                    style: TextStyle(
                        color: isPast
                            ? textColor.withValues(alpha: .60)
                            : textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    overflow: TextOverflow.fade,
                    softWrap: true,
                    parse(desc).body!.text,
                    style: TextStyle(
                        color: isPast
                            ? textColor.withValues(alpha: .60)
                            : textColor,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          if (weekday.isNotEmpty)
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
                          color: isPast
                              ? textColor.withValues(alpha: .60)
                              : textColor,
                          fontSize: 12),
                    ),
                    if (!isAd)
                      Text(
                        weekdaynp,
                        style: TextStyle(
                            color: isPast
                                ? textColor.withValues(alpha: .60)
                                : textColor,
                            fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
