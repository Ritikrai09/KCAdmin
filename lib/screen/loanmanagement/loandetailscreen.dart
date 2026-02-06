import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/screen/loanmanagement/loanpaymentscreen.dart';
import 'package:cnattendance/screen/loanmanagement/settlementlistscreen.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:gallery_image_viewer/gallery_image_viewer.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:readmore/readmore.dart';

import '../../provider/themecontroller.dart';
import '../../widget/buttonborder.dart';

class LoanDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loan = Get.arguments as LoanList;

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: Text(translate('loan_detail_screen.loan_detail'),style: TextStyle(color: textColor),),
            iconTheme: IconThemeData(color: textColor),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text(
                    loan.loanPurpose,
                    style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Date",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(loan.applicationDate,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        child: VerticalDivider(
                          width: 1,
                          color: textColor.withValues(alpha: .54),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Status",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(loan.status,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Interst Type",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(loan.interestType,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        child: VerticalDivider(
                          width: 1,
                          color: textColor.withValues(alpha: .54),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Interest Rate",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(loan.interestRate.toStringAsFixed(2) + "%",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Repayment",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text("${loan.currency} ${loan.repaymentAmount}",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        child: VerticalDivider(
                          width: 1,
                          color: textColor.withValues(alpha: .54),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Loan Type",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(loan.loanType,
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text("${loan.currency} ${loan.totalExpense}",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        height: 30,
                        child: VerticalDivider(
                          width: 1,
                          color: textColor.withValues(alpha: .54),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Monthly Due",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text("${loan.currency} ${loan.monthlyInstallment}",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (loan.description.isNotEmpty)
                    Card(
                      elevation: 0,
                      color: cardColor,
                      margin: EdgeInsets.only(top: 5),
                      shape: ButtonBorder(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Loan Description",
                              style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            ReadMoreText(
                              parse(loan.description ?? "").body!.text,
                              trimLines: 15,
                              colorClickableText: AppColor.primary,
                              trimMode: TrimMode.Line,
                              trimCollapsedText: ' Show more',
                              trimExpandedText: ' Show less',
                              style: TextStyle(
                                  color: textColor.withValues(alpha: .70),
                                  fontSize: 15,
                                  fontWeight: FontWeight.normal),
                              lessStyle: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                              moreStyle: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  GestureDetector(
                    onTap: () {
                      final imageProvider =
                          Image.network(loan.attachment).image;
                      showImageViewer(context, imageProvider,
                          swipeDismissible: true, onViewerDismissed: () {
                        print("dismissed");
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Attachment",
                            style: TextStyle(
                                color: textColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "View ->",
                            style: TextStyle(
                                color: textColor,
                                fontSize: 15,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (loan.remarks.isNotEmpty)
                    Card(
                      elevation: 0,
                      color: cardColor,
                      margin: EdgeInsets.only(top: 5),
                      shape: ButtonBorder(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Admin Remarks",
                              style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            ReadMoreText(
                              parse(loan.remarks ?? "").body!.text,
                              trimLines: 15,
                              colorClickableText: AppColor.primary,
                              trimMode: TrimMode.Line,
                              trimCollapsedText: ' Show more',
                              trimExpandedText: ' Show less',
                              style: TextStyle(
                                  color: textColor.withValues(alpha: .70),
                                  fontSize: 15,
                                  fontWeight: FontWeight.normal),
                              lessStyle: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                              moreStyle: TextStyle(
                                  color: textColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (loan.status.toLowerCase() != "pending")
                    Row(
                      spacing: 10,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.primary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(0),
                                          bottomLeft: Radius.circular(0),
                                          bottomRight: Radius.circular(10)))),
                              onPressed: () {
                                Get.to(LoanPaymentScreen(),
                                    arguments: loan.id.toString());
                              },
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                child: Center(
                                    child: Text(
                                  "All Due",
                                  style: TextStyle(color: Colors.white),
                                )),
                              )),
                        ),
                        Expanded(
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.primary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(0),
                                          bottomLeft: Radius.circular(0),
                                          bottomRight: Radius.circular(10)))),
                              onPressed: () {
                                Get.to(SettlementListScreen(), arguments: loan);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                child: Center(
                                    child: Text(
                                  "Settlement",
                                  style: TextStyle(color: Colors.white),
                                )),
                              )),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
