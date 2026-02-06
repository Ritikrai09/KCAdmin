import 'package:cnattendance/data/source/network/model/repayment/repaymentresponse.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class RepaymentBottomSheet extends StatefulWidget {
  final Repayment repayment;

  RepaymentBottomSheet({required this.repayment});

  @override
  State<StatefulWidget> createState() => RepaymentBottomSheetState();
}

class RepaymentBottomSheetState extends State<RepaymentBottomSheet> {
  @override
  Widget build(BuildContext context) {

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 5,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Summary",
                  style: TextStyle(fontSize: 18, color: textColor),
                ),
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.close,
                      size: 20,
                      color: textColor,
                    )),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Repayment Date",
                  style: TextStyle(fontSize: 15, color: textColor),
                ),
                Text(
                  widget.repayment.month + " " + widget.repayment.year,
                  style: TextStyle(
                      fontSize: 15,
                      color: textColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Status",
                  style: TextStyle(fontSize: 15, color: textColor),
                ),
                Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  color: widget.repayment.status == "active"
                      ? AppColor.primary
                      : widget.repayment.status == "paid"
                          ? Colors.green
                          : Colors.orange,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 5),
                    child: Text(
                      widget.repayment.status.toUpperCase(),
                      style: TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            Divider(
              color: textColor.withValues(alpha: .24),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Payment Summary",
                  style: TextStyle(
                      fontSize: 15,
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: textColor),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Princpal",
                  style: TextStyle(fontSize: 13, color: textColor),
                ),
                Text(
                  widget.repayment.principal,
                  style: TextStyle(
                      fontSize: 13,
                      color: textColor,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Interest",
                  style: TextStyle(fontSize: 13, color: textColor),
                ),
                Text(
                  "+" + widget.repayment.interest,
                  style: TextStyle(
                      fontSize: 13,
                      color: textColor,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
            Divider(
              color: textColor.withValues(alpha: .24),
              height: 1,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Schedule Payable",
                  style: TextStyle(fontSize: 15, color: textColor),
                ),
                Text(
                  widget.repayment.schedule.toString(),
                  style: TextStyle(
                      fontSize: 15,
                      color: textColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Divider(
              color: textColor.withValues(alpha: .70),
              height: 1,
            ),
            if (widget.repayment.settlement != "0")
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Settlement",
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                  Text(
                    widget.repayment.settlement,
                    style: TextStyle(
                        fontSize: 15,
                        color: textColor,
                        fontWeight: FontWeight.normal),
                  ),
                ],
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Balance",
                  style: TextStyle(fontSize: 15, color: textColor),
                ),
                Text(
                  widget.repayment.balance.toString(),
                  style: TextStyle(
                      fontSize: 15,
                      color: textColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
