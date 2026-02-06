import 'package:cnattendance/model/month.dart';
import 'package:cnattendance/provider/payslipprovider.dart';
import 'package:cnattendance/screen/profile/payslipdetailscreen.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../provider/themecontroller.dart';

class PaySlipScreen extends StatefulWidget {
  bool initital = true;

  @override
  State<StatefulWidget> createState() => PaySlipScreenState();
}

class PaySlipScreenState extends State<PaySlipScreen> {
  bool showAll = true;

  @override
  Future<void> didChangeDependencies() async {
    if (widget.initital) {
      context.read<PaySlipProvider>().getBS();

      if (showAll) {
        getAllValues();
      }

      widget.initital = false;
    }
    super.didChangeDependencies();
  }

  Future<void> getAllValues() async {
    await context.read<PaySlipProvider>().getPaySlipData(null, null);
  }

  void clearPaySlip() async {
    context.read<PaySlipProvider>().clearPaySlip();
  }

  @override
  Widget build(BuildContext context) {
    final month = context.watch<PaySlipProvider>().month;
    final year = context.watch<PaySlipProvider>().year;

    var selectedMonth = context.watch<PaySlipProvider>().selectedMonth;
    var selectedYear = context.watch<PaySlipProvider>().selectedYear;

    final dropdownColor = context.watch<ThemeController>().dropdownColor;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(
            translate('payslip_screen.payslip'),
            style: TextStyle(color: textColor),
          ),
          iconTheme: IconThemeData(color: textColor),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ToggleSwitch(
                    activeBgColor: [AppColor.primary],
                    activeFgColor: Colors.white,
                    inactiveFgColor: Colors.black,
                    inactiveBgColor: Colors.white,
                    minWidth: 100,
                    minHeight: 45,
                    initialLabelIndex: showAll ? 1 : 0,
                    totalSwitches: 2,
                    onToggle: (index) {
                      showAll = index == 1;
                      clearPaySlip();
                      setState(() {});
                    },
                    labels: ["Monthly", "Yearly"],
                  ),
                ),
                SizedBox(height: 10,),
                if(showAll)
                  Card(
                    shape: ButtonBorder(),
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    color: cardColor,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Consumer(
                                  builder: (context, value, child) {
                                    return year.isEmpty
                                        ? SizedBox.shrink()
                                        : Expanded(
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton2(
                                          isExpanded: true,
                                          items: (year)
                                              .map((item) =>
                                              DropdownMenuItem<int>(
                                                value: item,
                                                child: Text(
                                                  item.toString(),
                                                  style:
                                                  const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                  overflow: TextOverflow
                                                      .ellipsis,
                                                ),
                                              ))
                                              .toList(),
                                          value: selectedYear,
                                          onChanged: (value) {
                                            setState(() {
                                              context
                                                  .read<PaySlipProvider>()
                                                  .selectedYear =
                                              value as int;
                                            });
                                          },
                                          iconStyleData: IconStyleData(
                                            icon: const Icon(
                                              Icons
                                                  .arrow_forward_ios_outlined,
                                            ),
                                            iconSize: 14,
                                            iconEnabledColor: Colors.black,
                                            iconDisabledColor: Colors.grey,
                                          ),
                                          buttonStyleData: ButtonStyleData(
                                            height: 50,
                                            width: 160,
                                            padding: const EdgeInsets.only(
                                                left: 14, right: 14),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.only(
                                                  topLeft: Radius
                                                      .circular(10),
                                                  topRight:
                                                  Radius.circular(
                                                      0),
                                                  bottomLeft:
                                                  Radius.circular(
                                                      0),
                                                  bottomRight:
                                                  Radius.circular(
                                                      10)),
                                              color: dropdownColor,
                                            ),
                                            elevation: 0,
                                          ),
                                          dropdownStyleData:
                                          DropdownStyleData(
                                            maxHeight: 200,
                                            padding: null,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.only(
                                                  topLeft: Radius
                                                      .circular(0),
                                                  topRight:
                                                  Radius.circular(
                                                      10),
                                                  bottomLeft:
                                                  Radius.circular(
                                                      10),
                                                  bottomRight:
                                                  Radius.circular(
                                                      10)),
                                              color: HexColor("#FFFFFF"),
                                            ),
                                            elevation: 8,
                                          ),
                                          menuItemStyleData:
                                          MenuItemStyleData(
                                            height: 40,
                                            padding: const EdgeInsets.only(
                                                left: 14, right: 14),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: AppColor.primary,
                                  shape: ButtonBorder()),
                              onPressed: () async {
                                setState(() {
                                  EasyLoading.show(
                                      status: "Loading",
                                      maskType: EasyLoadingMaskType.black);
                                });
                                await context
                                    .read<PaySlipProvider>()
                                    .getPaySlipData(
                                    selectedYear, null);
                                setState(() {
                                  EasyLoading.dismiss(animation: true);
                                });
                              },
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(2.0),
                                child: Center(
                                  child: Text(
                                    "Request Payslip",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ))
                        ],
                      ),
                    ),
                  ),
                if (!showAll)
                  Card(
                    shape: ButtonBorder(),
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    color: cardColor,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Consumer(
                                builder: (context, value, child) {
                                  return year.isEmpty
                                      ? SizedBox.shrink()
                                      : Expanded(
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton2(
                                              isExpanded: true,
                                              items: (year)
                                                  .map((item) =>
                                                      DropdownMenuItem<int>(
                                                        value: item,
                                                        child: Text(
                                                          item.toString(),
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ))
                                                  .toList(),
                                              value: selectedYear,
                                              onChanged: (value) {
                                                setState(() {
                                                  context
                                                          .read<PaySlipProvider>()
                                                          .selectedYear =
                                                      value as int;
                                                });
                                              },
                                              iconStyleData: IconStyleData(
                                                icon: const Icon(
                                                  Icons
                                                      .arrow_forward_ios_outlined,
                                                ),
                                                iconSize: 14,
                                                iconEnabledColor: Colors.black,
                                                iconDisabledColor: Colors.grey,
                                              ),
                                              buttonStyleData: ButtonStyleData(
                                                height: 50,
                                                width: 160,
                                                padding: const EdgeInsets.only(
                                                    left: 14, right: 14),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(10),
                                                          topRight:
                                                              Radius.circular(
                                                                  0),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  10)),
                                                  color: dropdownColor,
                                                ),
                                                elevation: 0,
                                              ),
                                              dropdownStyleData:
                                                  DropdownStyleData(
                                                maxHeight: 200,
                                                padding: null,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(0),
                                                          topRight:
                                                              Radius.circular(
                                                                  10),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  10),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  10)),
                                                  color: HexColor("#FFFFFF"),
                                                ),
                                                elevation: 8,
                                              ),
                                              menuItemStyleData:
                                                  MenuItemStyleData(
                                                height: 40,
                                                padding: const EdgeInsets.only(
                                                    left: 14, right: 14),
                                              ),
                                            ),
                                          ),
                                        );
                                },
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Consumer(
                                builder: (context, value, child) {
                                  return month.isEmpty
                                      ? SizedBox.shrink()
                                      : Expanded(
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton2(
                                              isExpanded: true,
                                              items: (month)
                                                  .map((item) =>
                                                      DropdownMenuItem<Month>(
                                                        value: item,
                                                        child: Text(
                                                          item.name,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ))
                                                  .toList(),
                                              value: month[selectedMonth],
                                              onChanged: (value) {
                                                print((value as Month).index);
                                                setState(() {
                                                  context
                                                          .read<PaySlipProvider>()
                                                          .selectedMonth =
                                                      (value).index;
                                                });
                                              },
                                              iconStyleData: IconStyleData(
                                                icon: const Icon(
                                                  Icons
                                                      .arrow_forward_ios_outlined,
                                                ),
                                                iconSize: 14,
                                                iconEnabledColor: Colors.black,
                                                iconDisabledColor: Colors.grey,
                                              ),
                                              buttonStyleData: ButtonStyleData(
                                                height: 50,
                                                width: 160,
                                                padding: const EdgeInsets.only(
                                                    left: 14, right: 14),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(10),
                                                          topRight:
                                                              Radius.circular(
                                                                  0),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  10)),
                                                  color: dropdownColor,
                                                ),
                                                elevation: 0,
                                              ),
                                              dropdownStyleData:
                                                  DropdownStyleData(
                                                maxHeight: 200,
                                                padding: null,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(0),
                                                          topRight:
                                                              Radius.circular(
                                                                  10),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  10),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  10)),
                                                  color: HexColor("#FFFFFF"),
                                                ),
                                                elevation: 8,
                                              ),
                                              menuItemStyleData:
                                                  MenuItemStyleData(
                                                height: 40,
                                                padding: const EdgeInsets.only(
                                                    left: 14, right: 14),
                                              ),
                                            ),
                                          ),
                                        );
                                },
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: AppColor.primary,
                                  shape: ButtonBorder()),
                              onPressed: () async {
                                setState(() {
                                  EasyLoading.show(
                                      status: "Loading",
                                      maskType: EasyLoadingMaskType.black);
                                });
                                await context
                                    .read<PaySlipProvider>()
                                    .getPaySlipData(
                                        selectedYear, selectedMonth + 1);
                                setState(() {
                                  EasyLoading.dismiss(animation: true);
                                });
                              },
                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(2.0),
                                child: Center(
                                  child: Text(
                                    translate('payslip_screen.request_payslip'),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ))
                        ],
                      ),
                    ),
                  ),
                if (!showAll &&
                    context.watch<PaySlipProvider>().payslips.isNotEmpty)
                  SizedBox(
                    height: 10,
                  ),
                if (!showAll &&
                    context.watch<PaySlipProvider>().payslips.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Text(
                      translate('payslip_screen.result'),
                      style: TextStyle(color: textColor),
                    ),
                  ),
                ListView.builder(
                  primary: false,
                  shrinkWrap: true,
                  itemCount: context.watch<PaySlipProvider>().payslips.length,
                  itemBuilder: (context, index) {
                    final payslip =
                        context.read<PaySlipProvider>().payslips[index];
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(
                            PaySlipDetailScreen.routeName,
                            arguments: payslip.id);
                      },
                      child: Card(
                        shape: ButtonBorder(),
                        margin: EdgeInsets.symmetric(vertical: 10),
                        color: cardColor,
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      payslip.payslip_id,
                                      style: TextStyle(
                                          color: textColor, fontSize: 18),
                                    ),
                                    Card(
                                        margin: EdgeInsets.zero,
                                        color: Colors.green,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0, vertical: 2),
                                          child: Text(
                                            payslip.salary_cycle,
                                            style: TextStyle(color: Colors.white),
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  children: [
                                    Text(
                                      payslip.duration,
                                      style: TextStyle(color: textColor),
                                    ),
                                    Spacer(),
                                    Text(
                                      payslip.salary_from,
                                      style: TextStyle(color: textColor),
                                    ),
                                    Text(
                                      " - ",
                                      style: TextStyle(color: textColor),
                                    ),
                                    Text(
                                      payslip.salary_to,
                                      style: TextStyle(color: textColor),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5.0),
                                child: Divider(
                                  indent: 10,
                                  endIndent: 10,
                                  color: textColor.withValues(alpha: .54),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      translate('common.total'),
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 18),
                                    ),
                                    Text(
                                      context
                                              .watch<PaySlipProvider>()
                                              .currency +
                                          " " +
                                          payslip.net_salary,
                                      style: TextStyle(
                                          color: textColor,
                                          fontSize: 18,
                                          fontFamily: "",
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
