import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/themecontroller.dart';

class LeaveRow extends StatelessWidget {
  final int id;
  final String name;
  final String allocated;
  final String used;

  LeaveRow(this.id, this.name, this.used, this.allocated);

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return ClipRRect(
      borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
      child: Container(
        color: cardColor,
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              name,
              style: TextStyle(fontSize: 12, color: textColor),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  used.toString() == "null" ? "0" : used.toString(),
                  style: TextStyle(
                    fontSize: 24,
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Visibility(
                  visible: (allocated == "0") ? false : true,
                  child: Text(
                    '/',
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                ),
                Visibility(
                  visible: (allocated == "0") ? false : true,
                  child: Text(
                    allocated.toString(),
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
