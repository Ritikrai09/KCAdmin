import 'dart:math' as Math;

import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/data/source/network/model/loantyperesponse/loadtyperesponse.dart';
import 'package:cnattendance/data/source/network/model/repayment/repaymentresponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';

import '../../../repositories/loanrepository.dart';

class RepaymentController extends GetxController {
  final repository = LoanRepository();

  var repaymentList = Rxn<RepaymentList>();
  var showAllPayment = false.obs;

  Future<void> getRepaymentList(String loanId) async {
    try {
      repaymentList.value = null;
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      repaymentList.value = await repository.getRepaymentList(loanId);
      EasyLoading.dismiss(animation: true);
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  void togglePayments() {
    showAllPayment.value = !showAllPayment.value;
  }

  @override
  void onReady() {
    final loanId = Get.arguments.toString();
    getRepaymentList(loanId);
    super.onReady();
  }
}
