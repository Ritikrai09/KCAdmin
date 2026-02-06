import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';

import '../provider/themecontroller.dart';

class ShowLanguage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      height: 500,
      padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Text(
                    translate('common.select_language'),
                    style: TextStyle(fontSize: 18, color: textColor),
                  ),
                  Spacer(),
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(Icons.close,color: textColor,))
                ],
              ),
            ),
            languageCard("English", "🇺🇸", "en",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("русский", "🇷🇺", "ru",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("Española", "🇪🇸", "es",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("فارسی", "🇮🇷", "fa",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("हिंदी", "🇮🇳", "in",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("Turkish", "🇹🇷", "tr",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("Deutsch", "🇩🇪", "de",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("Français", "🇫🇷", "fr",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("नेपाली", "🇳🇵", "ne",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("عربي", "🇦🇪", "ar",textColor),
            Divider(
              endIndent: 10,
              indent: 10,
              height: 1,
              color: textColor.withValues(alpha: 30),
            ),
            languageCard("Português", "🇵🇹", "pt",textColor),
          ],
        ),
      ),
    );
  }

  Widget languageCard(String title, String flag, String language,Color textColor) {
    final storage = GetStorage();
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 5),
      dense: false,
      visualDensity: VisualDensity.compact,
      leading: Text(
        flag,
        style: TextStyle(fontSize: 20),
      ),
      trailing: language == storage.read("language")
          ? Icon(
        Icons.check,
        color: textColor,
      )
          : SizedBox.shrink(),
      title: Text(
        title,
        style: TextStyle(color: textColor),
      ),
      onTap: () {
        final storage = GetStorage();
        storage.write("language", language);
        Get.updateLocale(Locale(language));
      },
    );
  }
  
}