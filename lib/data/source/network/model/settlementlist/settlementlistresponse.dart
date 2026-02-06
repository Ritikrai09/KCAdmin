import 'dart:convert';

SettlementListResponse settlementListResponseFromJson(String str) => SettlementListResponse.fromJson(json.decode(str));

String settlementListResponseToJson(SettlementListResponse data) => json.encode(data.toJson());

class SettlementListResponse {
  bool status;
  String message;
  int statusCode;
  List<Settlement> data;

  SettlementListResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory SettlementListResponse.fromJson(Map<String, dynamic> json) => SettlementListResponse(
    status: json["status"],
    message: json["message"],
    statusCode: json["status_code"],
    data: List<Settlement>.from(json["data"].map((x) => Settlement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "status_code": statusCode,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Settlement {
  int id;
  String loanId;
  String loanTitleId;
  String requestedDate;
  String settlementType;
  String settlementMethod;
  String amount;
  String status;
  String reason;
  String remarks;
  String approvedBy;
  String currency;

  Settlement({
    required this.id,
    required this.loanId,
    required this.loanTitleId,
    required this.requestedDate,
    required this.settlementType,
    required this.settlementMethod,
    required this.amount,
    required this.status,
    required this.reason,
    required this.remarks,
    required this.approvedBy,
    required this.currency,
  });

  factory Settlement.fromJson(Map<String, dynamic> json) => Settlement(
    id: json["id"],
    loanId: json["loan_id"].toString(),
    loanTitleId: json["loan_title_id"].toString(),
    requestedDate: json["requested_date"],
    settlementType: json["settlement_type"],
    settlementMethod: json["settlement_method"],
    amount: json["amount"],
    status: json["status"],
    reason: json["reason"],
    remarks: json["remarks"],
    currency: json["currency"],
    approvedBy: json["approved_by"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "loan_id": loanId,
    "requested_date": requestedDate,
    "settlement_type": settlementType,
    "settlement_method": settlementMethod,
    "amount": amount,
    "status": status,
    "reason": reason,
    "remarks": remarks,
    "approved_by": approvedBy,
  };
}