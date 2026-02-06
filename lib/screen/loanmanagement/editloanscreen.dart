import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/screen/loanmanagement/controller/editloancontroller.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:focus_detector/focus_detector.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../data/source/network/model/loantyperesponse/loadtyperesponse.dart';
import '../../provider/themecontroller.dart';

class EditLoanScreen extends StatelessWidget {
  final loanAmount = TextEditingController();
  final loanPurpose = TextEditingController();
  final loanDesc = TextEditingController();

  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final model = Get.put(EditLoanController());
    final dropdownColor = context.watch<ThemeController>().dropdownColor;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Edit Loan",style: TextStyle(color: textColor),),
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

                  if (model.selectedLoanType.value == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Select Loan Type")));
                    return;
                  }
                  try {
                    final value = await model.updateLoan(
                        loanPurpose.text,
                        loanDesc.text,
                        loanAmount.text,
                        model.totalMonthlyEmi.toStringAsFixed(2),
                        model.totalAmountPayable.toStringAsFixed(2));
                    if (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Loan Created Successfully")));
                      Get.back();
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
            loanAmount.text =
                (Get.arguments as LoanList).totalExpense.toString();
            loanPurpose.text =
                (Get.arguments as LoanList).loanPurpose.toString();
            model.getLoanType();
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
                      "Loan Type",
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
                                  "Loan Type",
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
                          items: model.loanType
                              .map((item) => DropdownMenuItem<LoanType>(
                                    value: item,
                                    child: Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                          value: model.selectedLoanType.value,
                          onChanged: (value) {
                            model.selectedLoanType.value = value;

                            if (value != null) {
                              model.minLoanAmount.value =
                                  value.minimumAmount.toInt();
                              model.maxLoanAmount.value =
                                  value.maximumAmount.toInt();
                              model.termInMonth.value = value.term;
                              model.interestRate.value =
                                  value.interestRate.toInt();
                            } else {
                              model.minLoanAmount.value = 0;
                              model.maxLoanAmount.value = 0;
                              model.termInMonth.value = 0;
                              model.interestRate.value = 0;
                            }

                            model.selectedLoanType.refresh();
                            model.minLoanAmount.refresh();
                            model.maxLoanAmount.refresh();
                            model.calculateEMI(
                                loanAmount.text,
                                model.interestRate.value.toString(),
                                model.termInMonth.value.toString());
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
                              color: dropdownColor,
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
                    TextFormField(
                      controller: loanAmount,
                      keyboardType: TextInputType.number,
                      style: TextStyle(color: textColor),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Field is required";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        model.calculateEMI(
                            loanAmount.text,
                            model.interestRate.value.toString(),
                            model.termInMonth.value.toString());
                      },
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
                    Obx(
                      () => model.minLoanAmount.value != 0 ||
                              model.maxLoanAmount.value != 0
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Min: " +
                                        model.minLoanAmount.value
                                            .toStringAsFixed(0),style: TextStyle(color: textColor),),
                                    Text("Max: " +
                                        model.maxLoanAmount.value
                                            .toStringAsFixed(0),style: TextStyle(color: textColor),),
                                  ],
                                ),
                                Divider(
                                  color: textColor.withValues(alpha: .54),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Interest Type: ",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.normal,color: textColor),
                                    ),
                                    Text(
                                      model.selectedLoanType.value?.interestType
                                              .toUpperCase() ??
                                          "N/A",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,color: textColor),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Interest Rate: ",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.normal,color: textColor),
                                    ),
                                    Text(
                                      model.interestRate.toStringAsFixed(1) +
                                          "%",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,color: textColor),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Term (in Months): ",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,color: textColor)),
                                    Text(model.termInMonth.toStringAsFixed(0),
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,color: textColor)),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("EMI Amount",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,color: textColor)),
                                    Text(
                                        model.totalMonthlyEmi
                                            .toStringAsFixed(2),
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,color: textColor)),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Total Payable",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.normal,color: textColor)),
                                    Text(
                                        model.totalAmountPayable
                                            .toStringAsFixed(2),
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,color: textColor)),
                                  ],
                                ),
                                Divider(
                                  color: textColor.withValues(alpha: .54),
                                )
                              ],
                            )
                          : SizedBox.shrink(),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      maxLines: 1,
                      controller: loanPurpose,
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
                        hintText: "Purpose",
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
                    TextFormField(
                      maxLines: 5,
                      controller: loanPurpose,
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
                        hintText: translate('create_loan_screen.loan_detail'),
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
                    Obx(
                      () => model.serverattachment.value.isNotEmpty
                          ? SizedBox.shrink()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    translate(
                                        'create_tada_screen.add_attachment'),
                                    style: TextStyle(color: textColor),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    model.onAttachmentClicked();
                                  },
                                  child: Card(
                                      shape: CircleBorder(),
                                      color: cardColor,
                                      child: Padding(
                                        padding: const EdgeInsets.all(15),
                                        child: Icon(
                                          Icons.add,
                                          color: textColor,
                                        ),
                                      )),
                                ),
                              ],
                            ),
                    ),
                    Obx(() => model.serverattachment.value.contains("http")
                        ? Stack(
                            children: [
                              Image.network(
                                model.serverattachment.value,
                                width: double.infinity,
                                height: 150,
                                fit: BoxFit.cover,
                              ),
                              Positioned(
                                right: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    model.serverattachment.value = "";
                                    model.serverattachment.refresh();
                                  },
                                  child: Card(
                                      elevation: 0,
                                      color: Colors.black12,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.black,
                                        ),
                                      )),
                                ),
                              )
                            ],
                          )
                        : model.localattachment.value.isEmpty
                            ? SizedBox()
                            : ListTile(
                                title: Text(
                                  model.localattachment.value,
                                  style: TextStyle(color: textColor),
                                ),
                                trailing: GestureDetector(
                                    onTap: () {
                                      model.localattachment.value = "";
                                      model.localattachment.refresh();
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: textColor,
                                    )),
                              )),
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
