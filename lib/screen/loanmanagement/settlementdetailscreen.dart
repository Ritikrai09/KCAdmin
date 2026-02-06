import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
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

class SettlementDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final settlement = Get.arguments as Settlement;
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
            title: Text("Settlement Detail",style: TextStyle(color: textColor),),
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
                    settlement.loanTitleId,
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
                            Text(settlement.requestedDate,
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
                            Text(settlement.status,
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
                            Text("${settlement.approvedBy}",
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
                            Text(settlement.settlementType,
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
                              "Method",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text(settlement.settlementMethod,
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
                              "Total",
                              style: TextStyle(color: textColor.withValues(alpha: .70)),
                            ),
                            Text("${settlement.amount}",
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (settlement.reason.isNotEmpty)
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
                              parse(settlement.reason ?? "").body!.text,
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
                  if (settlement.remarks.isNotEmpty)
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
                              parse(settlement.remarks ?? "").body!.text,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
