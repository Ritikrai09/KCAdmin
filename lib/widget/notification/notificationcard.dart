import 'package:cnattendance/screen/general/generalscreen.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:provider/provider.dart';
import 'package:text_sizer_plus/text_sizer_plus.dart';

import '../../provider/themecontroller.dart';

class NotificationCard extends StatelessWidget {
  final int id;
  final String name;
  final String month;
  final String day;
  final String desc;
  final String date;

  NotificationCard(
      {required this.id,
      required this.name,
      required this.month,
      required this.day,
      required this.desc,
      required this.date});

  @override
  Widget build(BuildContext context) {

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      shape: ButtonBorder(),
      elevation: 0,
      color: cardColor,
      child: InkWell(
        onTap: () {
          Get.to(GeneralScreen(), arguments: {
            "title": name,
            "message": desc,
            "date" : date
          });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 3),
                child: Card(
                  shape: ButtonBorder(),
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  color: AppColor.primary,
                  child: Container(
                    width: 45,
                    height: 45,
                    padding: EdgeInsets.all(1),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          day,
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: TextSizerPlus(month,maxLines: 1, style: TextStyle(color: Colors.white,fontSize: 10)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        maxLines: 1,
                        softWrap: true,
                        name,
                        style: TextStyle(color: textColor, fontSize: 14),
                      ),
                      Text(
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        softWrap: true,
                        removeHtmlTags(desc),
                        style: TextStyle(color: textColor, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

String removeHtmlTags(String htmlText) {
  final document = html_parser.parse(htmlText);
  return document.body?.text ?? '';
}
