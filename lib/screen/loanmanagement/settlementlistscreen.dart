import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/screen/loanmanagement/controller/loancontroller.dart';
import 'package:cnattendance/screen/loanmanagement/controller/settlementcontroller.dart';
import 'package:cnattendance/screen/loanmanagement/createloanscreen.dart';
import 'package:cnattendance/screen/loanmanagement/createsettlementscreen.dart';
import 'package:cnattendance/screen/loanmanagement/editloanscreen.dart';
import 'package:cnattendance/screen/loanmanagement/editsettlementscreen.dart';
import 'package:cnattendance/screen/loanmanagement/loandetailscreen.dart';
import 'package:cnattendance/screen/loanmanagement/settlementdetailscreen.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:focus_detector/focus_detector.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class SettlementListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loan = Get.arguments as LoanList;
    final model = Get.put(SettlementController());
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Text(
            "Settlement",
            style: TextStyle(color: textColor),
          ),
          iconTheme: IconThemeData(color: textColor),
        ),
        floatingActionButton: loan.status.toLowerCase() == "pending" ||
                loan.status.toLowerCase() == "approved"
            ? FloatingActionButton(
                onPressed: () {
                  Get.to(CreateSettlementScreen(),
                      arguments: loan.id.toString());
                },
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                ),
                backgroundColor: AppColor.primary)
            : SizedBox.shrink(),
        body: FocusDetector(
          onVisibilityGained: () {
            model.getSettlementList(loan.id.toString());
          },
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(
                () => ListView.builder(
                  itemCount: model.settlementList.length,
                  itemBuilder: (context, index) {
                    final item = model.settlementList[index];
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(0),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(10))),
                        tileColor: cardColor,
                        onTap: () {
                          Get.to(SettlementDetailScreen(), arguments: item);
                        },
                        textColor: textColor,
                        iconColor: textColor,
                        title: Text(
                          item.requestedDate.toString(),
                          style: TextStyle(fontSize: 18),
                        ),
                        subtitle: Text(
                          "${item.currency} " + item.amount,
                          style: TextStyle(color: Colors.grey),
                        ),
                        trailing: item.status == "Pending"
                            ? GestureDetector(
                                onTap: () {
                                  if (item.status == "Pending") {
                                    Get.to(EditSettlementScreen(),
                                        arguments: item);
                                  } else {
                                    showToast(
                                        "Accepted/Rejected Loan can't be edited");
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.edit),
                                ),
                              )
                            : SizedBox.shrink(),
                        leading: Card(
                            color: item.status == "Pending"
                                ? Colors.orange
                                : item.status == "Rejected"
                                    ? Colors.red
                                    : Colors.green,
                            shape: CircleBorder(),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Text(
                                item.status == "Pending"
                                    ? "P"
                                    : item.status == "Rejected"
                                        ? "R"
                                        : "A",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18),
                              ),
                            )),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
