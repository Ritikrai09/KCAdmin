import 'package:cnattendance/widget/buttonborder.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class RulesCardView extends StatelessWidget {
  final String title;
  final String description;

  RulesCardView(this.title, this.description);

  @override
  Widget build(BuildContext context) {

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Card(
      shape: ButtonBorder(),
      elevation: 0,
      color: cardColor,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
        child: ExpandableTheme(
          data: ExpandableThemeData(
            iconPadding: EdgeInsets.all(0),
            iconColor: textColor,
            tapHeaderToExpand: true,
            animationDuration: Duration(milliseconds: 500),
          ),
          child: ExpandablePanel(
              header: Text(
                title,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
              collapsed: Html(
                shrinkWrap: true,
                style: {
                  "body": Style(color: textColor, fontSize: FontSize.medium,maxLines: 1)
                },
                data: description,
              ),
              expanded: Html(
                shrinkWrap: true,
                style: {
                  "body": Style(color: textColor, fontSize: FontSize.medium)
                },
                data: description,
              )
          ),
        ),
      ),
    );
  }
}
