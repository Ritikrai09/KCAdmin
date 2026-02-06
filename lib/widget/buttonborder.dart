import 'package:flutter/material.dart';

RoundedRectangleBorder ButtonBorder({Color color = Colors.transparent}) {
  return RoundedRectangleBorder(
      side: BorderSide(color: color),
      borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10), bottomRight: Radius.circular(10)));
}
