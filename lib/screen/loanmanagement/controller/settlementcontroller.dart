import 'dart:math' as Math;

import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/data/source/network/model/loantyperesponse/loadtyperesponse.dart';
import 'package:cnattendance/data/source/network/model/settlementdetail/settlementdetailresponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';

import '../../../repositories/loanrepository.dart';

class SettlementController extends GetxController {
  final repository = LoanRepository();

  var settlementList = <Settlement>[].obs;
  var settlementDetail = Rxn<SettlementDetailResponse>();

  var settlementType = "PARTIAL".obs;
  var settlementMethod = "SALARY".obs;

  Future<void> getSettlementList(String loanId) async {
    try {
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      final response = await repository.getSettlementList(loanId);
      settlementList.value = response.data;
      EasyLoading.dismiss(animation: true);
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  Future<bool> createSettlement(
      String loadId, String amount, String reason) async {
    try {
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      await repository.createSettlement(
          loadId,
          settlementType.value.toLowerCase(),
          settlementMethod.value.toLowerCase(),
          amount,
          reason);
      EasyLoading.dismiss(animation: true);
      return true;
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  Future<bool> updateSettlement(
      String settlementId, String loadId, String amount, String reason) async {
    try {
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      await repository.updateSettlement(
          settlementId,
          loadId,
          settlementType.value.toLowerCase(),
          settlementMethod.value.toLowerCase(),
          amount,
          reason);
      EasyLoading.dismiss(animation: true);
      return true;
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  Future<bool> getSettlementDetail(String loadId) async {
    try {
      EasyLoading.show(
          status: translate('loader.loading'),
          maskType: EasyLoadingMaskType.black);
      settlementDetail.value = await repository.getSettlementDetail(loadId);
      EasyLoading.dismiss(animation: true);
      return true;
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      rethrow;
    }
  }

  @override
  void onReady() {
    final loan = Get.arguments as LoanList;
    getSettlementList(loan.id.toString());
    super.onReady();
  }
}
