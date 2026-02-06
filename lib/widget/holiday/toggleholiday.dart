import 'package:cnattendance/provider/holidaycontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../provider/themecontroller.dart';

class ToggleHoliday extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final HolidayController model = Get.find();
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Obx(
      () => Center(
        child: ToggleSwitch(
          activeBgColor: [AppColor.primary],
          activeFgColor: Colors.white,
          inactiveFgColor: textColor,
          inactiveBgColor: Colors.transparent,
          minWidth: 100,
          minHeight: 45,
          initialLabelIndex: model.toggleValue.value,
          totalSwitches: 2,
          onToggle: (index) {
            model.toggleValue.value = index!;
            model.holidayListFilter();
          },
          labels: [
            translate('holiday_screen.upcoming'),
            translate('holiday_screen.past')
          ],
        ),
      ),
    );
  }
}
