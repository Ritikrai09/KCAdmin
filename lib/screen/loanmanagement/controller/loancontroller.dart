import 'dart:math' as Math;

import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/data/source/network/model/loantyperesponse/loadtyperesponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';

import '../../../repositories/loanrepository.dart';

class LoanController extends GetxController {
  final repository = LoanRepository();
  final loanType = <LoanType>[].obs;

  var selectedLoanType = Rxn<LoanType>();
  var minLoanAmount = 0.obs;
  var maxLoanAmount = 0.obs;
  var interestRate = 0.obs;
  var termInMonth = 0.obs;

  var totalAmountPayable = 0.0.obs;
  var totalMonthlyEmi = 0.0.obs;

  var attachment = "".obs;

  var loanList = <LoanList>[].obs;

  Future<void> getLoanType() async {
    loanType.clear();
    selectedLoanType.value = null;
    minLoanAmount.value = 0;
    maxLoanAmount.value = 0;
    interestRate.value = 0;
    termInMonth.value = 0;
    totalAmountPayable.value = 0.0;
    totalMonthlyEmi.value = 0.0;
    attachment.value = "";

    try {
      final response = await repository.getLoanTypes();
      loanType.value = response.data;
      loanType.refresh();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> getLoanList() async {
    try {
      final response = await repository.getLoans();
      loanList.value = response.data;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void calculateEMI(String principal, String rate, String tenure) {
    totalAmountPayable.value = 0.0;
    totalMonthlyEmi.value = 0.0;

    final principalNum = double.tryParse(principal) ?? 0.0;
    final rateNum = double.tryParse(rate) ?? 0.0;
    final tenureNum = double.tryParse(tenure) ?? 0.0;

    if (principalNum <= 0 || rateNum <= 0 || tenureNum <= 0) {
      totalMonthlyEmi.value = 0;
    }

    final monthlyRate = rateNum / 12 / 100;
    double fixedEMI = 0;
    double monthlyInterest = 0;

    if ((selectedLoanType.value?.interestType ?? "fixed") == "fixed") {
      monthlyInterest = principalNum * (rateNum / 100) / 12;
      final monthlyPrincipal = principalNum / tenureNum;
      fixedEMI = ((monthlyPrincipal + monthlyInterest) * 100).round() / 100;
    } else {
      final power = Math.pow(1 + monthlyRate, tenureNum);
      fixedEMI =
          ((principalNum * monthlyRate * power) / (power - 1) * 100).round() /
              100;
    }

    totalMonthlyEmi.value = fixedEMI;
    totalAmountPayable.value = (totalMonthlyEmi.value * tenureNum);
    totalAmountPayable.value = (totalAmountPayable * 100).round() / 100;
  }

  Future<bool> createLoan(String purpose, String desc, String loanAmount,
      String monthly, String repayment) async {
    try {
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      await repository.createLoan(selectedLoanType.value?.id.toString() ?? "",
          purpose, desc, loanAmount, monthly, repayment, attachment.value);
      EasyLoading.dismiss(animation: true);
      return true;
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  void onAttachmentClicked() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    final platformFile = result?.files.single;
    if (platformFile != null) {
      attachment.value = platformFile.path ?? "";
    }
  }

  @override
  void onReady() {
    super.onReady();
  }
}
