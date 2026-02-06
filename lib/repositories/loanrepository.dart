import 'dart:convert';
import 'dart:io';

import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/data/source/network/connect.dart';
import 'package:cnattendance/data/source/network/model/leaveissue/IssueLeaveResponse.dart';
import 'package:cnattendance/data/source/network/model/loanlistresponse/loanlistresponse.dart';
import 'package:cnattendance/data/source/network/model/repayment/repaymentresponse.dart';
import 'package:cnattendance/data/source/network/model/settlementdetail/settlementdetailresponse.dart';
import 'package:cnattendance/data/source/network/model/settlementlist/settlementlistresponse.dart';
import 'package:cnattendance/data/source/network/model/tadadetail/tadadetailresponse.dart';
import 'package:cnattendance/data/source/network/model/tadalist/tadalistresponse.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../data/source/network/model/loantyperesponse/loadtyperesponse.dart';

class LoanRepository {
  Future<LoanTypeResponse> getLoanTypes() async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response =
          await Connect().getResponse(Constant.LOAN_TYPE_URL, headers);
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = LoanTypeResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<SettlementListResponse> getSettlementList(String loanId) async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response = await Connect().getResponse(
          Constant.SETTLEMENT_LIST_URL + "?loan_id=${loanId}", headers);
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = SettlementListResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<SettlementDetailResponse> getSettlementDetail(String loanId) async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response = await Connect().getResponse(
          Constant.GET_SETTLEMENT_DETAIL_URL + "/${loanId}", headers);
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = SettlementDetailResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<RepaymentList> getRepaymentList(String loanId) async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

      final response = await Connect()
          .getResponse(Constant.REPAYMENT_LIST_URL + "/${loanId}", headers);
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = RepaymentListResponse.fromJson(responseData);

        return tadaResponse.data;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }

  }

  Future<LoanListResponse> getLoans() async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response =
          await Connect().getResponse(Constant.LOAN_LIST_URL, headers);
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = LoanListResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<IssueLeaveResponse> createLoan(
      String loanTypeId,
      String purpose,
      String description,
      String loanAmount,
      String monthly_installment,
      String repayment_amount,
      String filePath) async {
    Preferences preferences = Preferences();
    var uri =
        Uri.parse(await preferences.getAppUrl() + Constant.CREATE_LOAN_URL);

    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Content-type': 'multipart/form-data',
      'Authorization': 'Bearer $token'
    };

    var requests = http.MultipartRequest('POST', uri);
    requests.headers.addAll(headers);

    requests.fields.addAll({
      "loan_type_id": loanTypeId,
      "loan_purpose": purpose,
      "monthly_installment": monthly_installment,
      "description": description,
      "loan_amount": loanAmount,
      "repayment_amount": repayment_amount,
    });

    if (filePath.isNotEmpty) {
      final file = File(filePath);
      final stream = http.ByteStream(Stream.castFrom(file.openRead()));
      final length = await file.length();

      final multipartFile =
          http.MultipartFile('attachment', stream, length, filename: filePath);
      requests.files.add(multipartFile);
    }

    final responseStream = await requests.send();

    final response = await http.Response.fromStream(responseStream);
    debugPrint(response.toString());
    final responseData = json.decode(response.body);

    if (response.statusCode == 200) {
      final tadaResponse = IssueLeaveResponse.fromJson(responseData);
      return tadaResponse;
    } else {
      var errorMessage = responseData['message'];
      print(errorMessage);
      throw errorMessage;
    }
  }

  Future<IssueLeaveResponse> updateLoan(
      String id,
      String loanTypeId,
      String purpose,
      String description,
      String loanAmount,
      String monthly_installment,
      String repayment_amount,
      String filePath) async {
    Preferences preferences = Preferences();
    var uri =
        Uri.parse(await preferences.getAppUrl() + Constant.UPDATE_LOAN_URL);

    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Content-type': 'multipart/form-data',
      'Authorization': 'Bearer $token'
    };

    var requests = http.MultipartRequest('POST', uri);
    requests.headers.addAll(headers);

    requests.fields.addAll({
      "loan_id": id,
      "loan_type_id": loanTypeId,
      "loan_purpose": purpose,
      "monthly_installment": monthly_installment,
      "description": description,
      "loan_amount": loanAmount,
      "repayment_amount": repayment_amount,
    });

    if (filePath.isNotEmpty) {
      final file = File(filePath);
      final stream = http.ByteStream(Stream.castFrom(file.openRead()));
      final length = await file.length();

      final multipartFile =
          http.MultipartFile('attachment', stream, length, filename: filePath);
      requests.files.add(multipartFile);
    }

    final responseStream = await requests.send();

    final response = await http.Response.fromStream(responseStream);
    debugPrint(response.toString());
    final responseData = json.decode(response.body);

    if (response.statusCode == 200) {
      final tadaResponse = IssueLeaveResponse.fromJson(responseData);
      return tadaResponse;
    } else {
      var errorMessage = responseData['message'];
      print(errorMessage);
      throw errorMessage;
    }
  }

  Future<IssueLeaveResponse> createSettlement(
      String loanTypeId,
      String settlementType,
      String settlementMethod,
      String amount,
      String reason) async {
    Preferences preferences = Preferences();
    var uri =
        Uri.parse(await preferences.getAppUrl() + Constant.CREATE_LOAN_URL);

    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response =
          await Connect().postResponse(Constant.CREATE_SETTLEMEN_URL, headers, {
        "loan_id": loanTypeId,
        "settlement_type": settlementType.toLowerCase(),
        "settlement_method": settlementMethod.toLowerCase(),
        "amount": amount,
        "reason": reason,
      });
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = IssueLeaveResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<IssueLeaveResponse> updateSettlement(
      String settlementId,
      String loanTypeId,
      String settlementType,
      String settlementMethod,
      String amount,
      String reason) async {
    Preferences preferences = Preferences();
    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response = await Connect()
          .postResponse(Constant.UPDATE_SETTLEMENT_URL, headers, {
        "settlement_request_id": settlementId,
        "loan_id": loanTypeId,
        "settlement_type": settlementType,
        "settlement_method": settlementMethod,
        "amount": amount,
        "reason": reason,
      });
      debugPrint(response.body.toString());

      final responseData = json.decode(response.body);

      if (response.statusCode == 200) {
        final tadaResponse = IssueLeaveResponse.fromJson(responseData);

        return tadaResponse;
      } else {
        var errorMessage = responseData['message'];
        print(errorMessage);
        throw errorMessage;
      }
    } catch (e) {
      throw unknownError(e);
    }
  }

  Future<bool> getIsAd() async {
    Preferences preferences = Preferences();
    return await preferences.getEnglishDate();
  }
}
