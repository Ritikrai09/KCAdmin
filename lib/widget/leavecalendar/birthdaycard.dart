import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../provider/themecontroller.dart';

class BirthdayCard extends StatelessWidget {
  final int id;
  final String name;
  final String post;
  final String image;
  final String month;
  final String day;

  final String weekday;
  final String weekdaynp;
  final bool isAd;
  final bool isPast;
  final bool isToday;

  BirthdayCard({
    required this.id,
    required this.name,
    required this.post,
    required this.image,
    required this.day,
    required this.month,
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
      color: isToday ? Colors.yellow.withValues(alpha: .2) : cardColor,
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
                ? Colors.yellow.withValues(alpha: .2)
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
          SizedBox(
            width: 5,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                  Text(
                    overflow: TextOverflow.fade,
                    softWrap: true,
                    parse(post).body!.text,
                    style: TextStyle(color: textColor.withValues(alpha: .50), fontSize: 10),
                  ),
                ],
              ),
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
    );
  }
}
