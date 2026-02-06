import 'package:cnattendance/widget/cancel_leave_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../provider/themecontroller.dart';
import '../utils/constant.dart';

class LeaveDetailRow extends StatelessWidget {
  final int id;
  final String leaveTypeId;
  final String name;
  final String from;
  final String to;
  final String status;
  final String authorization;
  final String requestedAt;

  LeaveDetailRow(
      {required this.id,
      required this.leaveTypeId,
      required this.name,
      required this.from,
      required this.to,
      required this.status,
      required this.authorization,
      required this.requestedAt});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    void onLeaveCancelledClicked(int id) {
      showModalBottomSheet(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: false,
          backgroundColor: HexColor(theme == ThemeColor.custom
              ? appAlternateTheme
              : theme == ThemeColor.light
                  ? "#FFFFFF"
                  : "#000000"),
          builder: (context) {
            return CancelLeaveBottomSheet(
              id: id,
              leaveTypeId: leaveTypeId,
              authorization: authorization,
              from: from,
              to: to,
              name: name,
              requestedAt: requestedAt,
              status: status,
            );
          });
    }

    return GestureDetector(
      onTap: () {
        onLeaveCancelledClicked(id);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
        child: Container(
          color: cardColor,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  textBaseline: TextBaseline.alphabetic,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                          color: textColor,
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: [
                          Text(
                            "$from",
                            style: TextStyle(color: textColor, fontSize: 12),
                          ),
                          if (to.isNotEmpty)
                            Text(
                              " - ",
                              style:
                                  TextStyle(color: textColor, fontSize: 12),
                            ),
                          if (to.isNotEmpty)
                            Text(
                              "$to",
                              style:
                                  TextStyle(color: textColor, fontSize: 12),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        color: getStatus(),
                        child: Text(
                          status,
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Color getStatus() {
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
