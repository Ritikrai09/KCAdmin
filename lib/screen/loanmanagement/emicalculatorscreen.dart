import 'package:cnattendance/screen/loanmanagement/controller/emicalculatorcontroller.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../provider/themecontroller.dart';
import '../../widget/buttonborder.dart';

class EmiCalculatorScreen extends StatelessWidget {
  final loanAmt = TextEditingController();
  final interest = TextEditingController();
  final tenure = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final model = Get.put(EmiCalculatorController());

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("EMI Calculator",style: TextStyle(color: textColor),),
          iconTheme: IconThemeData(color: textColor),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Text(
                          "Loan Amount",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: loanAmt,
                          keyboardType: TextInputType.number,
                          style: TextStyle(color: textColor),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Field is required";
                            }
                            return null;
                          },
                          cursorColor: textColor,
                          decoration: InputDecoration(
                            hintText: "Decimal",
                            hintStyle: TextStyle(color: textColor.withValues(alpha: .70)),
                            labelStyle: TextStyle(color: textColor),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                            fillColor: cardColor,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: cardColor),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Text(
                          "Interest",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: interest,
                          keyboardType: TextInputType.number,
                          style: TextStyle(color: textColor),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Field is required";
                            }
                            return null;
                          },
                          cursorColor: textColor,
                          decoration: InputDecoration(
                            hintText: "(in %)",
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                            hintStyle: TextStyle(color: textColor.withValues(alpha: .70)),
                            labelStyle: TextStyle(color: textColor),
                            fillColor: cardColor,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: cardColor),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Text(
                          "Tenure",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: tenure,
                          maxLines: 1,
                          keyboardType: TextInputType.number,
                          style: TextStyle(color: textColor),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Field is required";
                            }
                            return null;
                          },
                          cursorColor: textColor,
                          decoration: InputDecoration(
                            hintText: "(in months)",
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10),
                            hintStyle: TextStyle(color: textColor.withValues(alpha: .70)),
                            labelStyle: TextStyle(color: textColor),
                            fillColor: cardColor,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: cardColor),
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                            errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(0),
                                    bottomLeft: Radius.circular(0),
                                    bottomRight: Radius.circular(10))),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Row(
                      children: [
                        Text(
                          "Interst Type",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        Obx(
                          () => ToggleSwitch(
                            borderWidth: 1,
                            borderColor: [cardColor],
                            curve: Curves.linear,
                            dividerColor: textColor,
                            activeBgColor: [AppColor.primary],
                            activeFgColor: Colors.white,
                            inactiveFgColor: textColor,
                            inactiveBgColor: Colors.transparent,
                            minWidth: 120,
                            minHeight: 45,
                            initialLabelIndex: model.interestType.value,
                            totalSwitches: 2,
                            onToggle: (index) {
                              model.changeType(index ?? 0);
                            },
                            labels: ["Fixed", "Deducting"],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(0),
                                  bottomLeft: Radius.circular(0),
                                  bottomRight: Radius.circular(10)))),
                      onPressed: () {
                        model.payments.clear();
                        model.yearlySchedule.clear();
                        model.payments.value = model.calculateEMI(
                            loanAmt.text, interest.text, tenure.text);
                        print(model.payments.value);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            translate('create_loan_screen.submit'),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )),
                  SizedBox(
                    height: 10,
                  ),
                  Obx(
                    () => model.totalAmountPayable.value == 0
                        ? SizedBox.shrink()
                        : Card(
                            color: cardColor,
                            elevation: 0,
                            shape: ButtonBorder(),
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "EMI Summary",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,color: textColor),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text(
                                        "Monthly EMI",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,color: textColor),
                                      ),
                                      Expanded(
                                          child: Text(
                                        model.totalMonthlyEmi.value
                                            .toStringAsFixed(2),
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,color: textColor),
                                      )),
                                    ],
                                  ),
                                  Divider(
                                    height: 5,
                                    color: textColor.withValues(alpha: .12),
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text(
                                        "Principal",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,color: textColor),
                                      ),
                                      Expanded(
                                          child: Text(
                                        (model.totalAmountPayable.value -
                                                model
                                                    .totalInterestPayable.value)
                                            .toStringAsFixed(2),
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,color: textColor),
                                      )),
                                    ],
                                  ),
                                  Divider(
                                    height: 5,
                                    color: textColor.withValues(alpha: .12),
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text(
                                        "Interest Payable",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,color: textColor),
                                      ),
                                      Expanded(
                                          child: Text(
                                        model.totalInterestPayable.value
                                            .toStringAsFixed(2),
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,color: textColor),
                                      )),
                                    ],
                                  ),
                                  Divider(
                                    height: 5,
                                    color: textColor.withValues(alpha: .12),
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Text(
                                        "Total Amount Payable",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,color: textColor),
                                      ),
                                      Expanded(
                                          child: Text(
                                        model.totalAmountPayable.value
                                            .toStringAsFixed(2),
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,color: textColor),
                                      )),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Obx(
                    () => ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      itemCount: model.yearlySchedule.keys.length,
                      itemBuilder: (context, index) {
                        final payments =
                            model.yearlySchedule.entries.toList()[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              model.yearlySchedule.keys.toList()[index],
                              style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Card(
                              elevation: 0,
                              color: Colors.black38,
                              shape: ButtonBorder(),
                              margin: EdgeInsets.only(bottom: 5),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 5),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Month",
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Payable",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Interest",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Princpal",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Balance",
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                            color: textColor,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            ListView.builder(
                              itemCount: payments.value.length,
                              shrinkWrap: true,
                              primary: false,
                              itemBuilder: (context, index) {
                                return Card(
                                  elevation: 0,
                                  color: cardColor,
                                  shape: ButtonBorder(),
                                  margin: EdgeInsets.only(bottom: 5),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 5),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            payments.value[index]['month'],
                                            textAlign: TextAlign.left,
                                            style:
                                                TextStyle(color: textColor),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            payments.value[index]['schedule']
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style:
                                                TextStyle(color: textColor),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            payments.value[index]['interest']
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style:
                                                TextStyle(color: textColor),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            payments.value[index]['principal']
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style:
                                                TextStyle(color: textColor),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            payments.value[index]['balance']
                                                .toString(),
                                            textAlign: TextAlign.right,
                                            style:
                                                TextStyle(color: textColor),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              height: 10,
                            ),
                          ],
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
