import 'package:cnattendance/screen/loanmanagement/controller/repaymentcontroller.dart';
import 'package:cnattendance/screen/loanmanagement/controller/settlementcontroller.dart';
import 'package:cnattendance/screen/loanmanagement/repayment_bottom_sheet.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import '../../widget/buttonborder.dart';

class LoanPaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(RepaymentController());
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
            scrolledUnderElevation: 0,
            title: Text("Repayment Detail",style: TextStyle(color: textColor),),
            iconTheme: IconThemeData(color: textColor),
          ),
          body: SingleChildScrollView(
            child: Obx(
              () => Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Card(
                      color: Colors.transparent,
                      elevation: 0,
                      shape: ButtonBorder(),
                      margin: EdgeInsets.zero,
                      child: Column(
                        children: [
                          Column(
                            children: [
                              Container(
                                height: 220,
                                width: 220,
                                padding: EdgeInsets.all(0),
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.center,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "Total Loan Paid",
                                            style: TextStyle(
                                                color: textColor,
                                                fontSize: 15,
                                                fontWeight: FontWeight.normal),
                                          ),
                                          Text(
                                            model.repaymentList.value
                                                    ?.total_paid_no_interest ??
                                                "0.0",
                                            style: TextStyle(
                                                color: textColor,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                    PieChart(
                                        curve: Curves.bounceIn,
                                        duration: Duration(seconds: 2),
                                        PieChartData(
                                            centerSpaceRadius: 70.0,
                                            startDegreeOffset: 180,
                                            sectionsSpace: 0,
                                            sections: [
                                              PieChartSectionData(
                                                value: double.tryParse((model
                                                            .repaymentList
                                                            .value
                                                            ?.total_paid_no_interest ??
                                                        "0.0")) ??
                                                    0.0,
                                                color: AppColor.primary,
                                                showTitle: false,
                                                radius: 35,
                                              ),
                                              PieChartSectionData(
                                                value: double.tryParse((model
                                                            .repaymentList
                                                            .value
                                                            ?.total_interest_paid ??
                                                        "0.0")) ??
                                                    0.0,
                                                color: Colors.red,
                                                showTitle: false,
                                                radius: 35,
                                              ),
                                              PieChartSectionData(
                                                value: double.tryParse((model
                                                            .repaymentList
                                                            .value
                                                            ?.total_remaining ??
                                                        "0.0")) ??
                                                    0.0,
                                                color: Colors.grey,
                                                showTitle: false,
                                                radius: 30,
                                              )
                                            ])),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  spacing: 10,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      color: AppColor.primary,
                                      width: 10,
                                      height: 10,
                                    ),
                                    Text("Paid",style: TextStyle(color: textColor),),
                                    Container(
                                      color: Colors.red,
                                      width: 10,
                                      height: 10,
                                    ),
                                    Text("Interest",style: TextStyle(color: textColor)),
                                    Container(
                                      color: Colors.grey,
                                      width: 10,
                                      height: 10,
                                    ),
                                    Text("Remaining",style: TextStyle(color: textColor)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Loan Apply Date",
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      model.repaymentList.value?.application_date ?? "N/A",
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Loan Amount",
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      "${model.repaymentList.value?.currency ?? ""} " +
                                          (model.repaymentList.value?.principal
                                                  .toString() ??
                                              "0"),
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Interest",
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      "${model.repaymentList.value?.currency ?? ""} " +
                                          (model.repaymentList.value
                                                  ?.interestPayable
                                                  .toString() ??
                                              "0"),
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "EMI Amount",
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      "${model.repaymentList.value?.currency ?? ""} " +
                                          (model.repaymentList.value?.monthlyEmi
                                                  .toString() ??
                                              "0"),
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Total Payable",
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      "${model.repaymentList.value?.currency ?? ""} " +
                                          (model.repaymentList.value
                                                  ?.totalPayable
                                                  .toString() ??
                                              "0"),
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Current Period",
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 12, color: textColor),
                                    ),
                                    Text(
                                      "${((model.repaymentList.value?.repayments.where(
                                            (element) =>
                                                element.status == "paid",
                                          ).length) ?? 0)} of ${model.repaymentList.value?.repayments.length} Months",
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 0,
                    ),
                    Text(
                      "Loan Payments",
                      style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    Obx(
                      () => ListView.separated(
                        separatorBuilder: (context, index) {
                          return Divider(
                            color: Colors.transparent,
                            height: 8,
                          );
                        },
                        primary: false,
                        shrinkWrap: true,
                        itemCount: (model.repaymentList.value?.repayments
                                        .length ??
                                    0) <=
                                3
                            ? (model.repaymentList.value?.repayments.length ??
                                0)
                            : model.showAllPayment.value
                                ? (model.repaymentList.value?.repayments
                                        .length ??
                                    0)
                                : 3,
                        itemBuilder: (context, index) {
                          final repayment =
                              model.repaymentList.value!.repayments[index];
                          final bool showYear = index == 0 ||
                              repayment.year !=
                                  model.repaymentList.value!
                                      .repayments[index - 1].year;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showYear)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 6.0, horizontal: 5),
                                  child: Text(
                                    repayment.year.toString(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              if (showYear)
                                Card(
                                  elevation: 0,
                                  color: textColor.withValues(alpha: .24),
                                  shape: ButtonBorder(),
                                  margin: EdgeInsets.zero,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0, vertical: 12),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 18,
                                          child: Text(
                                            "#",
                                            style: TextStyle(
                                                color: textColor,
                                                fontSize: 15,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ),
                                        Container(height: 15,width: 15,child: VerticalDivider(width: 1,color: textColor,)),
                                        Expanded(
                                            child: Text(
                                          "Date",
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.normal),
                                        )),
                                        Expanded(
                                            child: Text(
                                          "Payable",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.normal),
                                        )),
                                        Expanded(
                                            child: Text(
                                          "Balance",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.normal),
                                        )),
                                        Expanded(
                                            child: Text(
                                          "Status",
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 15,
                                              fontWeight: FontWeight.normal),
                                        )),
                                      ],
                                    ),
                                  ),
                                ),
                              if (showYear)
                                SizedBox(
                                  height: 5,
                                ),
                              GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                      context: context,
                                      useRootNavigator: true,
                                      builder: (context) {
                                        return RepaymentBottomSheet(
                                          repayment: repayment,
                                        );
                                      });
                                },
                                child: Card(
                                  color: cardColor,
                                  shape: ButtonBorder(),
                                  elevation: 0,
                                  margin: EdgeInsets.zero,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 18,
                                          child: Text(
                                            (index + 1).toString(),
                                            style: TextStyle(
                                                color: textColor,
                                                fontSize: 14,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ),
                                        Container(height: 15,width: 15,child: VerticalDivider(width: 1,color: textColor,)),
                                        Expanded(
                                            child: Text(
                                          repayment.month,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 14),
                                        )),
                                        Expanded(
                                            child: Text(
                                          repayment.schedule.toString(),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 14),
                                        )),
                                        Expanded(
                                            child: Text(
                                          repayment.balance.toString(),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: textColor,
                                              fontSize: 14),
                                        )),
                                        Expanded(
                                            child: Row(
                                          children: [
                                            Spacer(),
                                            Card(
                                              color: repayment.status ==
                                                      "active"
                                                  ? AppColor.primary
                                                  : repayment.status == "paid"
                                                      ? Colors.green
                                                      : Colors.orange,
                                              elevation: 0,
                                              margin: EdgeInsets.symmetric(vertical: 5),
                                              child: Container(
                                                width: 60,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 3,
                                                        horizontal: 3),
                                                child: Center(
                                                  child: Text(
                                                    repayment.status
                                                        .toUpperCase(),
                                                    textAlign: TextAlign.end,
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 8,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Obx(
                      () => Visibility(
                        visible:
                            (model.repaymentList.value?.repayments.length ??
                                    0) >
                                3,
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
                              model.togglePayments();
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(15),
                              child: Center(
                                  child: Text(
                                model.showAllPayment.isTrue
                                    ? "Hide Records"
                                    : "View All Records",
                                style: TextStyle(color: Colors.white),
                              )),
                            )),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
