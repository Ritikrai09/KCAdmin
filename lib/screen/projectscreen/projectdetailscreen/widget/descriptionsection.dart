import 'package:cnattendance/screen/projectscreen/projectdetailscreen/projectdetailcontroller.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../../../provider/themecontroller.dart';

class DescriptionSection extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    ProjectDetailController model = Get.find();

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      elevation: 0,
      color: cardColor,
      margin: EdgeInsets.zero,
      shape: ButtonBorder(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translate('project_detail_screen.description'),
              style: TextStyle(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 5,
            ),
            Obx(() =>ReadMoreText(
                parse(model.project.value.description).body!.text,
                trimLines: 4,
                colorClickableText: AppColor.primary,
                trimMode: TrimMode.Line,
                trimCollapsedText: ' ${translate('project_detail_screen.show_more')}',
                trimExpandedText: ' ${translate('project_detail_screen.show_less')}',
                style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.normal),
                lessStyle: TextStyle(
                    color: textColor, fontSize: 14, fontWeight: FontWeight.bold),
                moreStyle: TextStyle(
                    color: textColor, fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

}