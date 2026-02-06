import 'package:cnattendance/provider/dashboardprovider.dart';
import 'package:cnattendance/screen/awards/awardsscreen.dart';
import 'package:cnattendance/screen/dashboard/projectscreen.dart';
import 'package:cnattendance/screen/eventscreen/eventlistscreen.dart';
import 'package:cnattendance/screen/profile/holidayscreen.dart';
import 'package:cnattendance/screen/traning/traningscreen.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:flutter/material.dart';
import 'package:cnattendance/widget/homescreen/cardoverview.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import '../../screen/loanmanagement/loanpaymentscreen.dart';

class OverviewLoan extends StatelessWidget {
  OverviewLoan();

  @override
  Widget build(BuildContext context) {
    final loan = context.watch<DashboardProvider>().loanInstallment;

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return loan == null
        ? SizedBox.shrink()
        : GestureDetector(
            onTap: () {
              Get.to(LoanPaymentScreen(), arguments: loan.loan_id.toString());
            },
            child: Card(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 15),
              color: cardColor,
              elevation: 0,
              shape: ButtonBorder(),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "LOAN PAYMENT",
                            style: TextStyle(
                                color: textColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12),
                          ),
                        ),
                        Card(
                          margin: EdgeInsets.zero,
                          color: AppColor.primary,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 2),
                            child: Text(
                              "Active",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Outstanding Amount",
                                style: TextStyle(
                                    color: textColor.withValues(alpha: .70),
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "EMI Amount",
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                    color: textColor.withValues(alpha: .70),
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${loan.currency} ${loan.principal_amount}",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                "${loan.currency} ${loan.interest_amount}",
                                textAlign: TextAlign.end,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Next Due Date : ${loan.next_payment_date}",
                            style: TextStyle(
                                color: textColor.withValues(alpha: .70),
                                fontWeight: FontWeight.normal,
                                fontSize: 12),
                          ),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Card(
                                color: AppColor.primary.withValues(alpha: .7),
                                margin: EdgeInsets.zero,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadiusGeometry.circular(0)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5.0, vertical: 3),
                                  child: Row(
                                    spacing: 2,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.timelapse,
                                        color: Colors.white,
                                        size: 15,
                                      ),
                                      Text(
                                        "${loan.days_left} left",
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 11),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}
