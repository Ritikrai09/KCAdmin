import 'package:cnattendance/utils/constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:hexcolor/hexcolor.dart';

BoxDecoration RadialDecoration() {
  return BoxDecoration(
      image: getAppTheme() == "1"
          ? null
          : DecorationImage(
              image: AssetImage("assets/images/back.png"),
              fit: BoxFit.fitHeight,
              opacity: .7,
              alignment: Alignment.center),
      gradient: RadialGradient(colors: [
        HexColor(getAppTheme() == "2"
            ? appTheme
            : getAppTheme() == "0"
                ? "#000000"
                : "#FFFFFF"),
        HexColor(getAppTheme() == "2"
            ? appAlternateTheme
            : getAppTheme() == "0"
                ? "#000000"
                : "#FFFFFF"),
      ]));
}
