import 'package:cnattendance/data/source/network/model/loantyperesponse/loadtyperesponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
import 'package:cnattendance/screen/loanmanagement/controller/loancontroller.dart';
import 'package:cnattendance/screen/loanmanagement/controller/settlementcontroller.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:focus_detector/focus_detector.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class EditSettlementScreen extends StatelessWidget {
  final settlementAmount = TextEditingController();
  final settlementReason = TextEditingController();

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final settlement = Get.arguments as Settlement;
    final model = Get.put(SettlementController());
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;
    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Update Settlement",style: TextStyle(color: textColor),),
          iconTheme: IconThemeData(color: textColor),
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            margin: EdgeInsets.all(20),
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(0),
                            bottomLeft: Radius.circular(0),
                            bottomRight: Radius.circular(10)))),
                onPressed: () async {
                  if (!_form.currentState!.validate()) {
                    return;
                  }

                  try {
                    final response = await model.updateSettlement(
                        settlement.id.toString(),
                        settlement.loanId.toString(),
                        model.settlementType.value.toLowerCase() == "full"
                            ? model.settlementMethod.value.toLowerCase() ==
                                    "manual"
                                ? (model.settlementDetail.value?.data
                                        .manualAmount ??
                                    "")
                                : (model.settlementDetail.value?.data
                                        .salaryAmount ??
                                    "")
                            : settlementAmount.text,
                        settlementReason.text);

                    if (response) {
                      Get.back();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text("Create Settlement Successfully")));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content:
                              Text("Something went wrong, Try again later")));
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(
                    translate('create_loan_screen.submit'),
                    style: TextStyle(color: Colors.white),
                  ),
                )),
          ),
        ),
        body: FocusDetector(
          onVisibilityGained: () {
            settlementAmount.text = settlement.amount.toString();
            settlementReason.text = settlement.reason.toString();
            model.settlementType.value =
                settlement.settlementType.toUpperCase();
            model.settlementMethod.value =
                settlement.settlementMethod.toUpperCase();

            model.getSettlementDetail(settlement.loanId);
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Settlement Type",
                      style: TextStyle(color: textColor, fontSize: 15),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Obx(
                      () => DropdownButtonHideUnderline(
                        child: DropdownButton2(
                          isExpanded: true,
                          hint: Row(
                            children: [
                              SizedBox(
                                width: 4,
                              ),
                              Expanded(
                                child: Text(
                                  "Settlement Type",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: ["Partial".toUpperCase(), "Full".toUpperCase()]
                              .map((item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          value: model.settlementType.value,
                          onChanged: (value) {
                            model.settlementType.value = value!;
                            model.settlementType.refresh();
                          },
                          iconStyleData: IconStyleData(
                            icon: const Icon(
                              Icons.arrow_forward_ios_outlined,
                            ),
                            iconSize: 14,
                            iconEnabledColor: Colors.black,
                            iconDisabledColor: Colors.grey,
                          ),
                          buttonStyleData: ButtonStyleData(
                            height: 50,
                            width: double.infinity,
                            padding: const EdgeInsets.only(left: 14, right: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(0),
                                  bottomLeft: Radius.circular(0),
                                  bottomRight: Radius.circular(10)),
                              color: HexColor("#FFFFFF"),
                            ),
                            elevation: 0,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            padding: null,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(0),
                                  topRight: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10)),
                              color: HexColor("#FFFFFF"),
                            ),
                            elevation: 8,
                          ),
                          menuItemStyleData: MenuItemStyleData(
                            height: 40,
                            padding: const EdgeInsets.only(left: 14, right: 14),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "Settlement Method",
                      style: TextStyle(color: textColor, fontSize: 15),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Obx(
                      () => DropdownButtonHideUnderline(
                        child: DropdownButton2(
                          isExpanded: true,
                          hint: Row(
                            children: [
                              SizedBox(
                                width: 4,
                              ),
                              Expanded(
                                child: Text(
                                  "Settlement Method",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items:
                              ["Manual".toUpperCase(), "Salary".toUpperCase()]
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                  .toList(),
                          value: model.settlementMethod.value,
                          onChanged: (value) {
                            model.settlementMethod.value = value!;
                            model.settlementMethod.refresh();
                          },
                          iconStyleData: IconStyleData(
                            icon: const Icon(
                              Icons.arrow_forward_ios_outlined,
                            ),
                            iconSize: 14,
                            iconEnabledColor: Colors.black,
                            iconDisabledColor: Colors.grey,
                          ),
                          buttonStyleData: ButtonStyleData(
                            height: 50,
                            width: double.infinity,
                            padding: const EdgeInsets.only(left: 14, right: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(0),
                                  bottomLeft: Radius.circular(0),
                                  bottomRight: Radius.circular(10)),
                              color: HexColor("#FFFFFF"),
                            ),
                            elevation: 0,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            padding: null,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(0),
                                  topRight: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10)),
                              color: HexColor("#FFFFFF"),
                            ),
                            elevation: 8,
                          ),
                          menuItemStyleData: MenuItemStyleData(
                            height: 40,
                            padding: const EdgeInsets.only(left: 14, right: 14),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Obx(
                      () => model.settlementType.value == "FULL"
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Settlment Amount",
                                  style: TextStyle(
                                      color: textColor, fontSize: 15),
                                ),
                                Text(
                                  model.settlementMethod.value == "MANUAL"
                                      ? (model.settlementDetail.value?.data
                                              .manualAmount ??
                                          "N/A")
                                      : (model.settlementDetail.value?.data
                                              .salaryAmount ??
                                          "N/A"),
                                  style: TextStyle(
                                      color: textColor,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            )
                          : TextFormField(
                              controller: settlementAmount,
                              keyboardType: TextInputType.number,
                              style: TextStyle(color: textColor),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Field is required";
                                }
                                return null;
                              },
                              onChanged: (value) {},
                              cursorColor: textColor,
                              decoration: InputDecoration(
                                hintText: translate(
                                    'create_loan_screen.expected_loan_amount'),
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
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      maxLines: 5,
                      controller: settlementReason,
                      keyboardType: TextInputType.name,
                      style: TextStyle(color: textColor),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Field is required";
                        }
                        return null;
                      },
                      cursorColor: textColor,
                      decoration: InputDecoration(
                        hintText: "Reason",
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
                    SizedBox(
                      height: 10,
                    ),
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
