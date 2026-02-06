import 'package:cnattendance/data/source/network/model/complaintresponse/complaintresponse.dart';
import 'package:cnattendance/screen/complainscreen/complaincontroller.dart';
import 'package:cnattendance/utils/app_color.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class ComplaintBottomSheet extends StatefulWidget {
  final Complaint complaint;

  ComplaintBottomSheet(this.complaint);

  @override
  State<StatefulWidget> createState() => ComplaintBottomSheetState();
}

class ComplaintBottomSheetState extends State<ComplaintBottomSheet> {
  final reason = TextEditingController();

  void dismissLoader() {
    setState(() {
      EasyLoading.dismiss(animation: true);
    });
  }

  void showLoader() {
    setState(() {
      EasyLoading.show(
          status: "Requesting...", maskType: EasyLoadingMaskType.black);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ComplainController model = Get.find();

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      padding: EdgeInsets.only(
          top: 20,
          right: 20,
          left: 20,
          bottom: (MediaQuery.of(context).viewInsets.bottom) + 10),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.complaint.subject,
              style: TextStyle(
                  fontSize: 18,
                  color: textColor,
                  fontWeight: FontWeight.bold),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                widget.complaint.message,
                style: TextStyle(fontSize: 15, color: textColor),
              ),
            ),
            if (widget.complaint.response.isEmpty)
              SizedBox(
                height: 10,
              ),
            if (widget.complaint.response.isEmpty)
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
                  hintText: 'Write a response..',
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
            if (widget.complaint.response.isEmpty)
              SizedBox(
                height: 10,
              ),
            if(widget.complaint.response.isEmpty)
            Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: widget.complaint.response.isNotEmpty
                        ? AppColor.primary.withValues(alpha: .5)
                        : AppColor.primary,
                    padding: EdgeInsets.zero,
                    shape: ButtonBorder(),
                  ),
                  onPressed: widget.complaint.response.isNotEmpty
                      ? null
                      : () {
                          sendResponse(model);
                        },
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      widget.complaint.response.isEmpty
                          ? 'Response'
                          : "Already Responsed",
                      style: TextStyle(color: textColor),
                    ),
                  )),
            ),
            if (widget.complaint.response.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                color: cardColor,
                shape: ButtonBorder(),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    widget.complaint.response,
                    style: TextStyle(fontSize: 15, color: textColor),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendResponse(ComplainController model) async {
    if (reason.text.isEmpty) {
      showToast("Response can't be empty");
      return;
    }
    try {
      showLoader();
      var (status, message) =
          await model.saveResponseComplaint(reason.text, widget.complaint.id);
      dismissLoader();
      model.page = 1;
      model.getCompaints();
      showToast(message);
      Get.back();
    } catch (e) {
      dismissLoader();
    }
  }
}
