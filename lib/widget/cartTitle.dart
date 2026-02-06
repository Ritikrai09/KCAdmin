import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/themecontroller.dart';

class CardTitle extends StatelessWidget {
  final String value;
  final String title;

  CardTitle(this.title, this.value);

  @override
  Widget build(BuildContext context) {

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: textColor, fontSize: 15),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Text(
              value,
              style: TextStyle(
                  color: textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}