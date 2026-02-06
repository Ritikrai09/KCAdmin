import 'dart:convert';

RepaymentListResponse repaymentListResponseFromJson(String str) =>
    RepaymentListResponse.fromJson(json.decode(str));

String repaymentListResponseToJson(RepaymentListResponse data) =>
    json.encode(data.toJson());

class RepaymentListResponse {
  bool status;
  String message;
  int statusCode;
  RepaymentList data;

  RepaymentListResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory RepaymentListResponse.fromJson(Map<String, dynamic> json) =>
      RepaymentListResponse(
        status: json["status"],
        message: json["message"],
        statusCode: json["status_code"],
        data: RepaymentList.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "status_code": statusCode,
        "data": data.toJson(),
      };
}

class RepaymentList {
  String monthlyEmi;
  String principal;
  String interestPayable;
  String totalPayable;
  String currency;
  String total_interest_paid;
  String total_paid_no_interest;
  String total_remaining;
  String application_date;
  List<Repayment> repayments;

  RepaymentList({
    required this.monthlyEmi,
    required this.principal,
    required this.interestPayable,
    required this.totalPayable,
    required this.repayments,
    required this.currency,
    required this.total_interest_paid,
    required this.total_remaining,
    required this.application_date,
    required this.total_paid_no_interest,
  });

  factory RepaymentList.fromJson(Map<String, dynamic> json) => RepaymentList(
        monthlyEmi: json["monthly_emi"]?.toString() ?? "",
        principal: json["principal"]?.toString() ?? "",
        interestPayable: json["total_interest"]?.toString() ?? "",
        totalPayable: json["total_payable"]?.toString() ?? "",
        currency: json["currency"].toString(),
        total_interest_paid: json["total_interest_paid"].toString(),
        total_paid_no_interest: json["total_paid_no_interest"].toString(),
        total_remaining: json["total_remaining"].toString(),
        application_date: json["application_date"].toString() ?? "",
        repayments: List<Repayment>.from(
            json["repayments"].map((x) => Repayment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "monthly_emi": monthlyEmi,
        "principal": principal,
        "interest_payable": interestPayable,
        "total_payable": totalPayable,
        "currency": currency,
        "repayments": List<dynamic>.from(repayments.map((x) => x.toJson())),
      };
}

class Repayment {
  String year;
  String month;
  String schedule;
  String interest;
  String principal;
  String settlement;
  String balance;
  String status;

  Repayment({
    required this.year,
    required this.month,
    required this.schedule,
    required this.interest,
    required this.principal,
    required this.settlement,
    required this.balance,
    required this.status,
  });

  factory Repayment.fromJson(Map<String, dynamic> json) => Repayment(
        year: json["year"].toString(),
        month: json["month"].toString(),
        schedule: json["schedule"]?.toString() ?? "",
        interest: json["interest"].toString(),
        principal: json["principal"].toString(),
        settlement: json["settlement"].toString(),
        balance: json["balance"]?.toString() ?? "",
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "month": month,
        "schedule": schedule,
        "interest": interest,
        "principal": principal,
        "balance": balance,
        "status": status,
      };
}
