import 'package:cnattendance/data/source/network/model/dashboard/OfficeTime.dart';
import 'package:cnattendance/data/source/network/model/dashboard/RecentAward.dart';
import 'package:cnattendance/data/source/network/model/dashboard/loaninstallment.dart';
import 'package:cnattendance/data/source/network/model/eventlistresponse/eventdetailresponse.dart';
import 'package:cnattendance/data/source/network/model/hollidays/Holidays.dart';
import 'package:cnattendance/data/source/network/model/teamsheet/Employee.dart'
    as employees;
import 'package:cnattendance/data/source/network/model/trainingresponse/trainingresponse.dart';

import 'User.dart';
import 'EmployeeTodayAttendance.dart';
import 'Overview.dart';
import 'Company.dart';

class Dashboard {
  Dashboard({
    required this.user,
    required this.employeeTodayAttendance,
    required this.officeTime,
    required this.overview,
    required this.company,
    required this.employeeWeeklyReport,
    required this.shift_dates,
    required this.employee,
    required this.holiday,
    required this.recentAward,
    required this.recentTraining,
    required this.recentEvent,
    required this.loanInstallment,
  });

  factory Dashboard.fromJson(dynamic json) {
    return Dashboard(
      user: User.fromJson(json['user']),
      employeeTodayAttendance:
          EmployeeTodayAttendance.fromJson(json['employee_today_attendance']),
      overview: Overview.fromJson(json['overview']),
      company: Company.fromJson(json['company']),
      officeTime: OfficeTime.fromJson(json['office_time']),
      employeeWeeklyReport: json['employee_weekly_report'],
      shift_dates: List.from(json['shift_dates']),
      employee: json["teamMembers"] != null
          ? List<employees.Employee>.from(
              json['teamMembers'].map((x) => employees.Employee.fromJson(x)))
          : [],
      holiday: json["recent_holiday"] != null
          ? Holidays.fromJson(json["recent_holiday"])
          : null,
      recentAward: json["recent_award"] != null
          ? RecentAward.fromJson(json['recent_award'])
          : null,
      recentTraining: json["recent_training"] != null
          ? Training.fromMap(json['recent_training'])
          : null,
      recentEvent: json["recent_event"] != null
          ? EventApi.fromMap(json['recent_event'])
          : null,
      loanInstallment: json["loan_installment"] != null
          ? LoanInstallment.fromJson(json['loan_installment'])
          : null,
    );
  }

  User user;
  EmployeeTodayAttendance employeeTodayAttendance;
  Overview overview;
  OfficeTime officeTime;
  Company company;
  List<dynamic> employeeWeeklyReport;
  List<String> shift_dates;
  List<employees.Employee> employee;
  Holidays? holiday;
  RecentAward? recentAward;
  Training? recentTraining;
  EventApi? recentEvent;
  LoanInstallment? loanInstallment;
}
