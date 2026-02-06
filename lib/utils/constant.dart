import 'package:cnattendance/model/month.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_cropper/image_cropper.dart';

class Constant {
  static const production = "http://127.0.0.1:8000/";

  static const appUrl = production;

  /**
   * Change value based on your need.
   */
  static const MAIN_URL = production;

  static const API_URL = "api";
  static const PRIVACY_POLICY_URL = MAIN_URL + "privacy";

  static const LOGIN_URL = "$API_URL/login";
  static const LOGOUT_URL = "$API_URL/logout";
  static const DASHBOARD_URL = "$API_URL/dashboard";
  static const APP_SETTINGS_URL = "$API_URL/app-setting";

  static const CHECK_IN_URL = "$API_URL/employees/check-in";
  static const CHECK_OUT_URL = "$API_URL/employees/check-out";
  static const ATTENDANCE_URL = "$API_URL/employees/attendance";
  static const SEND_LOCATION = "$API_URL/users/location";

  static const ADD_NFC_URL = "$API_URL/nfc/store";

  static const SEND_PUSH_NOTIFICATION = "$API_URL/employee/push";

  static const ATTENDANCE_REPORT_URL = "$API_URL/employees/attendance-detail";
  static const LEAVE_TYPE_URL = "$API_URL/leave-types";
  static const LEAVE_TYPE_DETAIL_URL =
      "$API_URL/leave-requests/employee-leave-requests";
  static const ISSUE_LEAVE = "$API_URL/leave-requests/store";
  static const ISSUE_TIME_LEAVE = "$API_URL/time-leave-requests/store";
  static const CANCEL_LEAVE = "$API_URL/leave-requests/cancel";
  static const CANCEL_TIME_LEAVE = "$API_URL/time-leave-requests/cancel";
  static const PROFILE_URL = "$API_URL/users/profile";
  static const EMPLOYEE_PROFILE_URL = "$API_URL/users/profile-detail";
  static const CONTENT_URL = "$API_URL/static-page-content";
  static const TEAM_SHEET_URL = "$API_URL/users/company/team-sheet";
  static const LEAVE_CALENDAR_API =
      "$API_URL/leave-requests/employee-leave-calendar";
  static const LEAVE_CALENDAR_BY_DAY_API =
      "$API_URL/leave-requests/employee-leave-list";
  static const OFFICE_CALENDAR_API = "$API_URL/employee/office-calendar";
  static const HOLIDAYS_API = "$API_URL/holidays";
  static const CHANGE_PASSWORD_API = "$API_URL/users/change-password";
  static const RULES_API = "$API_URL/company-rules";
  static const EDIT_PROFILE_URL = "$API_URL/users/update-profile";
  static const NOTIFICATION_URL = "$API_URL/notifications";
  static const NOTICE_URL = "$API_URL/notices";
  static const MEETING_URL = "$API_URL/team-meetings";

  static const PROJECT_DASHBOARD_URL = "$API_URL/project-management-dashboard";
  static const PROJECT_LIST_URL = "$API_URL/assigned-projects-list";
  static const PROJECT_DETAIL_URL = "$API_URL/assigned-projects-detail";
  static const TASK_LIST_URL = "$API_URL/assigned-task-list";
  static const TASK_DETAIL_URL = "$API_URL/assigned-task-detail";
  static const UPDATE_CHECKLIST_TOGGLE_URL =
      "$API_URL/assigned-task-checklist/toggle-status";
  static const UPDATE_TASK_TOGGLE_URL =
      "$API_URL/assigned-task-detail/change-status";
  static const EMPLOYEE_DETAIL_URL = "$API_URL/users/profile-detail";
  static const GET_COMMENT_URL = "$API_URL/assigned-task-comments";
  static const SAVE_COMMENT_URL = "$API_URL/assigned-task/comments/store";
  static const DELETE_COMMENT_URL = "$API_URL/assigned-task/comment/delete";
  static const DELETE_REPLY_URL = "$API_URL/assigned-task/reply/delete";

  static const TADA_LIST_URL = "$API_URL/employee/tada-lists";
  static const TADA_DETAIL_URL = "$API_URL/employee/tada-details";
  static const TADA_STORE_URL = "$API_URL/employee/tada/store";
  static const TADA_UPDATE_URL = "$API_URL/employee/tada/update";
  static const TADA_DELETE_ATTACHMENT_URL =
      "$API_URL/employee/tada/delete-attachment";

  static const ADVANCE_SALARY_LIST_URL =
      "$API_URL/employee/advance-salaries-lists";
  static const ADVANCE_SALARY_CREATE_URL =
      "$API_URL/employee/advance-salaries/store";
  static const ADVANCE_SALARY_UPDATE_URL =
      "$API_URL/employee/advance-salaries-detail/update";
  static const ADVANCE_SALARY_DETAIL_URL =
      "$API_URL/employee/advance-salaries-detail";

  static const SUPPORT_URL = "$API_URL/support/query-store";
  static const DEPARTMENT_LIST_URL = "$API_URL/support/department-lists";
  static const SUPPORT_LIST_URL = "$API_URL/support/get-user-query-lists";

  static const PAYSLIP_LIST_URL = "$API_URL/employee/payslip";
  static const PAYSLIP_DETAIL_URL = "$API_URL/employee/payslip/";
  static const SSF_HISTORY_URL = "$API_URL/payroll/ssf-history";

  static const APPLY_RESIGNATION_URL = "$API_URL/resignation/store";
  static const RESIGNATION_URL = "$API_URL/resignation/";

  static const TRAINING_LIST_URL = "$API_URL/training/";
  static const EVENT_LIST_URL = "$API_URL/events/";
  static const EVENT_DETAIL_URL = "$API_URL/event/";

  static const AWARDS_URL = "$API_URL/awards/";

  static const ASSETS_URL = "$API_URL/assets/";
  static const ASSETS_RETURN_URL = "$API_URL/asset-return/";

  static const WARNING_LIST_URL = "$API_URL/warning";
  static const WARNING_RESPONSE_URL = "$API_URL/warning/store/";

  static const COMPLAINT_LIST_URL = "$API_URL/complaint";
  static const COMPLAINT_RESPONSE_URL = "$API_URL/complaint/response/store/";
  static const COMPLAINT_APPLY_URL = "$API_URL/complaint/store";

  static const EMPLOYEE_DEPARTMENT_URL = "$API_URL/department-employees/";

  static const LOAN_TYPE_URL = "$API_URL/loan-types/";
  static const CREATE_LOAN_URL = "$API_URL/employee/loan/store";
  static const UPDATE_LOAN_URL = "$API_URL/employee/loan/update";
  static const LOAN_LIST_URL = "$API_URL/employee/loan-lists";
  static const REPAYMENT_LIST_URL = "$API_URL/employee/repayment-list";

  static const SETTLEMENT_LIST_URL = "$API_URL/employee/loan/settlement-requests";
  static const CREATE_SETTLEMEN_URL = "$API_URL/employee/loan/settlement-request/store";
  static const UPDATE_SETTLEMENT_URL = "$API_URL/employee/loan/settlement-request/update";
  static const GET_SETTLEMENT_DETAIL_URL = "$API_URL/employee/settlement-detail";

  static const GET_LEAVE_LOGS = "$API_URL/leave-requests/logs";

  static const GET_OFFICE_CALENDAR = "$API_URL/office-calendar";

  static const TOTAL_WORKING_HOUR = 8;
}

extension StringExtension on String {
  bool isUnique() {
    return true;
  }
}

void showToast(String message) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.white,
      textColor: Colors.black,
      fontSize: 12);
}

String unknownError(e) {
  try {
    if (e is String) {
      throw e.toString();
    } else {
      var errorMessage = e['message'];
      throw errorMessage;
    }
  } catch (e) {
    throw e.toString();
  }
}

String findKey(Map<String, dynamic> map) {
  for (var entry in map.entries) {
    if (entry.value is Map && entry.value['identifier'] != null) {
      List<int> identifierValue = List<int>.from(entry.value['identifier']);
      if (identifierValue.toString() != "[]") {
        debugPrint(identifierValue.toString());
        return identifierValue.toString();
      }
    }
  }
  return "[]";
}

final List<Month> engMonth = [
  Month(0, 'January'),
  Month(1, 'Febuary'),
  Month(2, 'March'),
  Month(3, 'April'),
  Month(4, 'May'),
  Month(5, 'June'),
  Month(6, 'July'),
  Month(7, 'August'),
  Month(8, 'September'),
  Month(9, 'October'),
  Month(10, 'November'),
  Month(11, 'December'),
];

final List<Month> nepaliMonth = [
  Month(0, 'Baisakh'),
  Month(1, 'Jestha'),
  Month(2, 'Asadh'),
  Month(3, 'Shwaran'),
  Month(4, 'Bhadra'),
  Month(5, 'Asoj'),
  Month(6, 'Kartik'),
  Month(7, 'Mangsir'),
  Month(8, 'Poush'),
  Month(9, 'Magh'),
  Month(10, 'Falgun'),
  Month(11, 'Chaitra'),
];

int calc() {
  return 10 - 5;
}

void value() {
  int value = calc();
}

String getAppTheme() {
  final box = GetStorage();
  return box.read('APPTHEME') ?? "0";
}

bool getAnimation() {
  final box = GetStorage();
  return box.read('animation') ?? true;
}

bool isTodayBetween(DateTime start, DateTime? end) {
  final today = DateTime.now();
  
  print(start);
  print(end);

  final current = DateTime(today.year, today.month, today.day);
  final from = DateTime(start.year, start.month, start.day);

  if (end == null) {
    return current.isAtSameMomentAs(from);
  }

  final to = DateTime(end.year, end.month, end.day);

  return current.isAfter(from.subtract(const Duration(days: 1)))
      && current.isBefore(to.add(const Duration(days: 1)));
}

bool isPast(DateTime start, DateTime? end) {
  final today = DateTime.now();
  final current = DateTime(today.year, today.month, today.day);

  final from = DateTime(start.year, start.month, start.day);

  // If end is null → treat as a single date
  if (end == null) {
    return from.isBefore(current);
  }

  final to = DateTime(end.year, end.month, end.day);

  return to.isBefore(current);
}

String appTheme = "#011754";
String appAlternateTheme = "#041033";

String radialBoxTheme = appAlternateTheme;

//light theme constant
String ltextColor = "#000000";

//dark theme constant
String dtextColor = "#ffffff";

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}
