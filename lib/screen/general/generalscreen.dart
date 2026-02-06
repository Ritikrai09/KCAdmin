import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../provider/themecontroller.dart';

class GeneralScreen extends StatelessWidget {
  var outputDate = "".obs;

  Future<void> checkAd(DateTime tempDate) async {
    Preferences preferences = Preferences();
    final isAd = await preferences.getEnglishDate();
    if (!isAd) {
      outputDate.value =
          NepaliDateFormat("dd-MM-yyyy").format(tempDate.toNepaliDateTime());
    }
  }

  @override
  Widget build(BuildContext context) {
    final param = Get.arguments;

    if (param["date"] != "") {
      DateTime tempDate = DateFormat("yyyy-MM-dd").parse(param["date"]);
      var outputFormat = DateFormat('MM-dd-yyyy');
      outputDate.value = outputFormat.format(tempDate);

      checkAd(tempDate);
    }

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Scaffold(
      body: Container(
        decoration: RadialDecoration(),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(translate('general_screen.notification_detail'),
                style: TextStyle(color: textColor)),
            iconTheme: IconThemeData(color: textColor),
            elevation: 0,
          ),
          body: SafeArea(
            child: Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            param["title"],
                            style: TextStyle(color: textColor, fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    if (outputDate != "")
                      Card(
                        elevation: 0,
                        color: cardColor,
                        margin: EdgeInsets.zero,
                        shape: ButtonBorder(),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                translate('general_screen.published_date'),
                                style: TextStyle(
                                    color: textColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              Spacer(),
                              Text(
                                outputDate.value,
                                style:
                                    TextStyle(color: textColor, fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                    Card(
                      elevation: 0,
                      color: cardColor,
                      margin: EdgeInsets.only(top: 10),
                      shape: ButtonBorder(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Description",
                              style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Html(
                              style: {
                                "body": Style(
                                    color: textColor, fontSize: FontSize.medium)
                              },
                              data: param["message"],
                              onLinkTap: (url, attributes, element) async {
                                if (await canLaunchUrl(Uri.parse(url!))) {
                                  await launchUrl(Uri.parse(url));
                                } else {
                                  throw 'Could not launch $url';
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
