import 'package:cnattendance/provider/leaveprovider.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/utils/navigationservice.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../provider/themecontroller.dart';
import 'customalertdialog.dart';

class CancelLeaveBottomSheet extends StatefulWidget {
  int id;
  String leaveTypeId;
  final String name;
  final String from;
  final String to;
  final String status;
  final String authorization;
  final String requestedAt;

  CancelLeaveBottomSheet(
      {required this.id,
      required this.leaveTypeId,
      required this.name,
      required this.from,
      required this.to,
      required this.status,
      required this.authorization,
      required this.requestedAt});

  @override
  State<StatefulWidget> createState() =>
      CancelLeaveBottomSheetState(id, leaveTypeId);
}

class CancelLeaveBottomSheetState extends State<CancelLeaveBottomSheet> {
  int id;
  String leaveTypeId;
  final reason = TextEditingController();
  bool showWithdraw = false;

  CancelLeaveBottomSheetState(this.id, this.leaveTypeId);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        Provider.of<LeaveProvider>(context, listen: false)
            .getLeaveLogs(id.toString(), leaveTypeId);
      },
    );
    super.initState();
  }

  void withdraw() async {
    try {
      if (widget.status.toLowerCase() == "approved") {
        if (reason.text.isEmpty) {
          NavigationService()
              .showSnackBar("Leave Cancel Status", "Reason is required");
          return;
        }
      }

      setState(() {
        showLoader();
      });
      final leaveData = Provider.of<LeaveProvider>(context, listen: false);

      final response =
          await leaveData.cancelLeave(id, leaveTypeId, reason.text);

      setState(() {
        dismissLoader();
        showWithdraw = false;
      });
      if (!mounted) {
        return;
      }
      if (response.statusCode == 200 || response.statusCode == 401) {
        NavigationService().showSnackBar("Leave Status", response.message);
        Navigator.pop(context);
        await leaveData.getLeaveTypeDetail();
      }
    } catch (e) {
      NavigationService().showSnackBar("Cancel Leave", e.toString());
      setState(() {
        dismissLoader();
      });
    }
  }

  void dismissLoader() {
    setState(() {
      EasyLoading.dismiss(animation: true);
    });
  }

  void showLoader() {
    setState(() {
      EasyLoading.show(
          status: translate('loader.canceling'),
          maskType: EasyLoadingMaskType.black);
    });
  }

  @override
  Widget build(BuildContext context) {
    final leaveLogs =
        Provider.of<LeaveProvider>(context, listen: true).leaveLogList;

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return SingleChildScrollView(
      child: SafeArea(
        child: Container(
          decoration: RadialDecoration(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 5,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Leave Summary",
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
                    "Leave Type",
                    style: TextStyle(
                        color: textColor.withValues(alpha: .70), fontSize: 15),
                  ),
                  Text(
                    widget.name,
                    style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Start Date",
                    style: TextStyle(
                        color: textColor.withValues(alpha: .70), fontSize: 15),
                  ),
                  Text(
                    widget.from,
                    style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "End Date",
                    style: TextStyle(
                        color: textColor.withValues(alpha: .70), fontSize: 15),
                  ),
                  Text(
                    widget.to,
                    style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Requested On",
                    style: TextStyle(
                        color: textColor.withValues(alpha: .70), fontSize: 15),
                  ),
                  Text(
                    widget.requestedAt,
                    style: TextStyle(
                        color: textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              if (widget.authorization.isNotEmpty)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Acknowledged By",
                      style: TextStyle(
                          color: textColor.withValues(alpha: .70),
                          fontSize: 15),
                    ),
                    Text(
                      widget.authorization,
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Status",
                    style: TextStyle(
                        color: textColor.withValues(alpha: .70), fontSize: 15),
                  ),
                  Card(
                    margin: EdgeInsets.zero,
                    color: getStatus(widget.status),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 3),
                      child: Text(
                        widget.status,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              if (leaveLogs.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(
                      height: 2,
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text("Leave Approval History",
                        style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.normal)),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: FixedTimeline.tileBuilder(
                        mainAxisSize: MainAxisSize.min,
                        theme: TimelineThemeData(
                            nodePosition: 0,
                            connectorTheme: ConnectorThemeData(
                                color: AppColor.primary,
                                space: 20,
                                indent: 3,
                                thickness: 3)),
                        builder: TimelineTileBuilder.connectedFromStyle(
                          connectionDirection: ConnectionDirection.after,
                          connectorStyleBuilder: (context, index) {
                            final item = leaveLogs[index];
                            return (item.status.toLowerCase() == "pending")
                                ? ConnectorStyle.dashedLine
                                : ConnectorStyle.solidLine;
                          },
                          contentsBuilder: (context, index) {
                            final item = leaveLogs[index];
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Card(
                                      elevation: 0,
                                      margin: EdgeInsets.zero,
                                      color: (item.status.toLowerCase() ==
                                              "pending")
                                          ? Colors.orange
                                          : (item.status.toLowerCase() ==
                                                  "approved")
                                              ? Colors.green
                                              : Colors.red,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 2),
                                        child: Text(
                                          item.status,
                                          style: TextStyle(fontSize: 10),
                                        ),
                                      )),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Text(
                                        item.employeeCode,
                                        style: TextStyle(fontSize: 10),
                                      ),
                                      Icon(
                                        Icons.circle,
                                        color: Colors.grey,
                                        size: 10,
                                      ),
                                      Text(
                                        item.role,
                                        style: TextStyle(fontSize: 10),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    item.approverName,
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Row(
                                      children: [
                                        Text(
                                          "Note: ",
                                          style: TextStyle(fontSize: 10),
                                        ),
                                        Text(
                                          item.note,
                                          style: TextStyle(fontSize: 10),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          indicatorStyleBuilder: (context, index) =>
                              IndicatorStyle.dot,
                          itemExtent: 100.0,
                          firstConnectorStyle: ConnectorStyle.solidLine,
                          lastConnectorStyle: ConnectorStyle.solidLine,
                          contentsAlign: ContentsAlign.basic,
                          itemCount: leaveLogs.length,
                        ),
                      ),
                    )
                  ],
                ),
              if (widget.status.toLowerCase() != "rejected")
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 5,
                    ),
                    Divider(
                      height: 2,
                    ),
                    if (widget.status.toLowerCase() != "approved")
                      SizedBox(
                        height: 8,
                      ),
                    if (widget.status.toLowerCase() == "approved" ||
                        widget.status.toLowerCase() == "pending")
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          "Cancel Leave",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 15,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                    if (widget.status.toLowerCase() == "approved" &&
                        showWithdraw)
                      TextField(
                        textAlignVertical: TextAlignVertical.top,
                        controller: reason,
                        maxLines: 3,
                        onTapOutside: (event) {
                          FocusScopeNode currentFocus = FocusScope.of(context);
                          if (!currentFocus.hasPrimaryFocus &&
                              currentFocus.focusedChild != null) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          }
                        },
                        style: TextStyle(color: textColor),
                        //editing controller of this TextField
                        cursorColor: textColor,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          hintText: 'Reason',
                          hintStyle: TextStyle(color: textColor),
                          prefixIcon: Icon(Icons.edit_note, color: textColor),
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
                    if (widget.status.toLowerCase() == "approved" ||
                        widget.status.toLowerCase() == "pending")
                      Padding(
                        padding: const EdgeInsets.only(top: 15.0,bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.only(right: 5),
                                child: TextButton(
                                    style: TextButton.styleFrom(
                                        backgroundColor: AppColor.primary,
                                        shape: ButtonBorder()),
                                    onPressed: () async {
                                      //CustomAlertDialog("Are you sure you want to withdraw request");
                                      if (!showWithdraw) {
                                        setState(() {
                                          showWithdraw = true;
                                        });
                                      } else {
                                        withdraw();
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      child: Text(
                                        !showWithdraw
                                            ? "Withdraw Request"
                                            : "Submit",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    )),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.only(left: 5),
                                child: TextButton(
                                    style: TextButton.styleFrom(
                                        backgroundColor: AppColor.primary,
                                        shape: ButtonBorder()),
                                    onPressed: () {
                                      if (showWithdraw) {
                                        setState(() {
                                          showWithdraw = false;
                                        });
                                      } else {
                                        Navigator.pop(context);
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      child: Text(
                                        showWithdraw
                                            ? "Cancel"
                                            : translate('common.go_back'),
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    )),
                              ),
                            ),
                          ],
                        ),
                      )
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color getStatus(String status) {
    switch (status) {
      case "Approved":
        return Colors.green;
      case "Rejected":
        return Colors.redAccent;
      case "Pending":
        return Colors.orange;
      case "Cancelled":
        return Colors.red;
      default:
        return Colors.orange;
    }
  }
}
