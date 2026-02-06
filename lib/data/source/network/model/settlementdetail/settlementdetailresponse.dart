import 'dart:convert';

SettlementDetailResponse settlementDetailResponseFromJson(String str) =>
    SettlementDetailResponse.fromJson(json.decode(str));

String settlementDetailResponseToJson(SettlementDetailResponse data) =>
    json.encode(data.toJson());

class SettlementDetailResponse {
  bool status;
  String message;
  int statusCode;
  Data data;

  SettlementDetailResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory SettlementDetailResponse.fromJson(Map<String, dynamic> json) =>
      SettlementDetailResponse(
        status: json["status"],
        message: json["message"],
        statusCode: json["status_code"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "status_code": statusCode,
        "data": data.toJson(),
      };
}

class Data {
  String interestStartDate;
  String interestRate;
  String interestAmount;
  String loanAmount;
  String interestType;
  String salaryAmount;
  String manualAmount;

  Data({
    required this.interestStartDate,
    required this.interestRate,
    required this.interestAmount,
    required this.loanAmount,
    required this.interestType,
    required this.salaryAmount,
    required this.manualAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        interestStartDate: json["interest_start_date"].toString(),
        interestRate: json["interest_rate"].toString(),
        interestAmount: json["interest_amount"].toString(),
        loanAmount: json["loan_amount"].toString(),
        interestType: json["interest_type"].toString(),
        salaryAmount: json["salaryAmount"].toString(),
        manualAmount: json["manualAmount"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "interest_start_date": interestStartDate,
        "interest_rate": interestRate,
        "interest_amount": interestAmount,
        "loan_amount": loanAmount,
        "interest_type": interestType,
        "salaryAmount": salaryAmount,
        "manualAmount": manualAmount,
      };
}
