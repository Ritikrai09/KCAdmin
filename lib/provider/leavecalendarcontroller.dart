import 'dart:convert';
import 'dart:developer';

import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/data/source/network/model/meeting/MeetingDomain.dart';
import 'package:cnattendance/data/source/network/model/officecalendar/officecalendarresponse.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

import '../data/source/network/model/trainingresponse/trainingresponse.dart';

class LeaveCalendarController extends GetxController {
  var current = DateTime(DateTime.now().year, DateTime.now().month,DateTime.now().day).obs;
  var selected = DateTime(DateTime.now().year, DateTime.now().month,DateTime.now().day).obs;
  var currentMonth = DateTime.now().month.obs;
  var nextMonth = (DateTime.now().month + 1).obs;


  var selectedTab = "Holiday".obs;

  void changeTab(String tab){
    selectedTab.value = tab;
  }

  var clickedDate = RxnString();

  var holidayList = <Holiday>[].obs;
  var filterholidayList = <Holiday>[].obs;

  var birthdayList = <Birthday>[].obs;
  var filterbirthdayList = <Birthday>[].obs;

  var leaveList = <Leave>[].obs;
  var filterleaveList = <Leave>[].obs;

  var timeLeaveList = <Leave>[].obs;
  var filtertimeLeaveList = <Leave>[].obs;

  var traningList = <Training>[].obs;
  var filtertraningList = <Training>[].obs;

  var meetingList = <MeetingDomain>[].obs;
  var filtermeetingList = <MeetingDomain>[].obs;

  var eventList = <Event>[].obs;
  var filtereventList = <Event>[].obs;

  var isAd = true.obs;

  Future<void> getIsAd() async {
    Preferences preferences = Preferences();

    isAd.value = await preferences.getEnglishDate();
  }

  Future<OfficeCalendarResponse> getOfficeCalendar() async {
    clickedDate.value = null;
    Preferences preferences = Preferences();
    var uri =
        Uri.parse(await preferences.getAppUrl() + Constant.GET_OFFICE_CALENDAR);

    String token = await preferences.getToken();

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token'
    };

    try {
      final response = await http.get(uri, headers: headers);

      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        log(responseData.toString());
        final responseJson = OfficeCalendarResponse.fromJson(responseData);

        holidayList.value = responseJson.data.holiday;
        birthdayList.value = responseJson.data.birthdays;
        leaveList.value = responseJson.data.leaves;
        timeLeaveList.value = responseJson.data.timeLeaves;
        meetingList.value = responseJson.data.teamMeeting;
        eventList.value = responseJson.data.events;
        traningList.value = responseJson.data.trainings;

        getCalendarForDate(DateTime(DateTime.now().year, DateTime.now().month,DateTime.now().day));

        return responseJson;
      } else {
        var errorMessage = responseData['message'];
        throw errorMessage;
      }
    } catch (error) {
      rethrow;
    }
  }

  void getCalendarForDate(DateTime date) {
    selected.value = date;
    clickedDate.value = isAd.value
        ? DateFormat("MMMM dd").format(date)
        : NepaliDateFormat("dd MMMM").format(date.toNepaliDateTime());
    filterholidayList.value = holidayList.where(
      (element) {
        final eventDate = element.eventDate;
        return eventDate.year == date.year &&
            eventDate.month == date.month &&
            eventDate.day == date.day;
      },
    ).toList();

    filterbirthdayList.value = birthdayList.where((element) {
      final dob = element.dob;
      return dob.month == date.month && dob.day == date.day;
    }).toList();

    final holidaySet = holidayList.map((h) {
      final d = h.eventDate;
      return DateTime(d.year, d.month, d.day);
    }).toSet();

    final selectedDate = DateTime(date.year, date.month, date.day);

    filterleaveList.value = leaveList.where((leave) {
      if (leave.leaveFromAd == null || leave.leaveToAd == null) return false;

      // parse leaveToAd (string) safely
      final toAd = DateTime.tryParse(leave.leaveToAd!) ?? leave.leaveFromAd!;
      final from = DateTime(leave.leaveFromAd!.year, leave.leaveFromAd!.month,
          leave.leaveFromAd!.day);
      final to = DateTime(toAd.year, toAd.month, toAd.day);

      // if the selected date is a holiday, exclude the leave
      if (holidaySet.contains(selectedDate)) return false;

      // inclusive check: selected between from..to
      return !selectedDate.isBefore(from) && !selectedDate.isAfter(to);
    }).toList();

    filtertraningList.value = traningList.where((leave) {
      if (leave.startDateAd == null || leave.endDateAd == null) return false;

      // parse leaveToAd (string) safely
      final toAd = DateTime.tryParse(leave.endDateAd!) ?? leave.startDateAd!;
      final from = DateTime(leave.startDateAd!.year, leave.startDateAd!.month,
          leave.startDateAd!.day);
      final to = DateTime(toAd.year, toAd.month, toAd.day);

      // if the selected date is a holiday, exclude the leave
      if (holidaySet.contains(selectedDate)) return false;

      // inclusive check: selected between from..to
      return !selectedDate.isBefore(from) && !selectedDate.isAfter(to);
    }).toList();

    filtereventList.value = eventList.where((leave) {
      if (leave.startDateAd == null || leave.endDateAd == null) return false;

      // parse leaveToAd (string) safely
      final toAd = DateTime.tryParse(leave.endDateAd!) ?? leave.startDateAd!;
      final from = DateTime(leave.startDateAd!.year, leave.startDateAd!.month,
          leave.startDateAd!.day);
      final to = DateTime(toAd.year, toAd.month, toAd.day);

      // if the selected date is a holiday, exclude the leave
      if (holidaySet.contains(selectedDate)) return false;

      // inclusive check: selected between from..to
      return !selectedDate.isBefore(from) && !selectedDate.isAfter(to);
    }).toList();

    filtertimeLeaveList.value = timeLeaveList.where((element) {
      final timeLeave = element.issueDateAd ?? DateTime.now();
      return timeLeave.year == date.year &&
          timeLeave.month == date.month &&
          timeLeave.day == date.day;
    }).toList();

    filtermeetingList.value = meetingList.where((element) {
      final timeLeave = element.meetingDateAd;
      return timeLeave.year == date.year &&
          timeLeave.month == date.month &&
          timeLeave.day == date.day;
    }).toList();
  }

  void onResetValue() {
    current.value = DateTime(DateTime.now().year, DateTime.now().month,DateTime.now().day);
    selected.value = DateTime(DateTime.now().year, DateTime.now().month,DateTime.now().day);
    currentMonth.value = DateTime.now().month;
    nextMonth.value = (DateTime.now().month + 1);
    clickedDate.value = null;

    getCalendarForDate(current.value);
  }

  @override
  void onReady() {
    getIsAd();
    super.onReady();
  }
}
