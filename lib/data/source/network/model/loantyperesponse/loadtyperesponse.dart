import 'dart:convert';

LoanTypeResponse lonnTypeResponseFromJson(String str) =>
    LoanTypeResponse.fromJson(json.decode(str));

String lonnTypeResponseToJson(LoanTypeResponse data) =>
    json.encode(data.toJson());

class LoanTypeResponse {
  bool status;
  String message;
  int statusCode;
  List<LoanType> data;

  LoanTypeResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory LoanTypeResponse.fromJson(Map<String, dynamic> json) =>
      LoanTypeResponse(
        status: json["status"],
        message: json["message"],
        statusCode: json["status_code"],
        data:
            List<LoanType>.from(json["data"].map((x) => LoanType.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "status_code": statusCode,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class LoanType {
  int id;
  String name;
  double minimumAmount;
  double maximumAmount;
  double interestRate;
  String interestType;
  int term;

  LoanType({
    required this.id,
    required this.name,
    required this.minimumAmount,
    required this.maximumAmount,
    required this.interestRate,
    required this.interestType,
    required this.term,
  });

  factory LoanType.fromJson(Map<String, dynamic> json) => LoanType(
        id: json["id"],
        name: json["name"],
        minimumAmount: double.tryParse(json["minimum_amount"].toString()) ?? 0,
        maximumAmount: double.tryParse(json["maximum_amount"].toString()) ?? 0,
        interestRate: double.tryParse(json["interest_rate"].toString()) ?? 0,
        interestType: json["interest_type"].toString(),
        term: int.tryParse(json["term"].toString()) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "minimum_amount": minimumAmount,
        "maximum_amount": maximumAmount,
        "interest_rate": interestRate,
        "interest_type": interestType,
        "term": term,
      };
}
