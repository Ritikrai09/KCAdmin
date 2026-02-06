import 'dart:convert';

LoanListResponse loanListResponseFromJson(String str) => LoanListResponse.fromJson(json.decode(str));

String loanListResponseToJson(LoanListResponse data) => json.encode(data.toJson());

class LoanListResponse {
  bool status;
  String message;
  int statusCode;
  List<LoanList> data;

  LoanListResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory LoanListResponse.fromJson(Map<String, dynamic> json) => LoanListResponse(
    status: json["status"],
    message: json["message"],
    statusCode: json["status_code"],
    data: List<LoanList>.from(json["data"].map((x) => LoanList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "status_code": statusCode,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class LoanList {
  int id;
  String loanId;
  String loanType;
  String loanTypeId;
  double totalExpense;
  String status;
  String remarks;
  String description;
  String applicationDate;
  String repaymentFrom;
  double monthlyInstallment;
  double repaymentAmount;
  String issueDate;
  String loanPurpose;
  double interestRate;
  String interestType;
  double nextInterestAmount;
  String loanDueAt;
  String attachment;
  String updatedBy;
  String paymentMethod;
  String currency;

  LoanList({
    required this.id,
    required this.loanId,
    required this.loanType,
    required this.loanTypeId,
    required this.totalExpense,
    required this.status,
    required this.remarks,
    required this.description,
    required this.applicationDate,
    required this.repaymentFrom,
    required this.monthlyInstallment,
    required this.repaymentAmount,
    required this.issueDate,
    required this.loanPurpose,
    required this.interestRate,
    required this.interestType,
    required this.nextInterestAmount,
    required this.loanDueAt,
    required this.attachment,
    required this.updatedBy,
    required this.paymentMethod,
    required this.currency,
  });

  factory LoanList.fromJson(Map<String, dynamic> json) => LoanList(
    id: json["id"],
    loanId: json["loan_id"],
    loanType: json["loan_type"],
    loanTypeId: json["loan_type_id"].toString(),
    totalExpense: double.tryParse(json["total_expense"]!.toString())??0.0,
    status: json["status"],
    remarks: json["remarks"],
    description: json["description"],
    applicationDate: json["application_date"],
    repaymentFrom: json["repayment_from"],
    monthlyInstallment: double.tryParse(json["monthly_installment"]!.toString())??0.0,
    repaymentAmount: double.tryParse(json["repayment_amount"]!.toString())??0.0,
    issueDate: json["issue_date"],
    loanPurpose: json["loan_purpose"],
    interestRate: double.tryParse(json["interest_rate"]!.toString())??0.0,
    interestType: json["interest_type"],
    nextInterestAmount: double.tryParse(json["next_interest_amount"]!.toString())??0.0,
    loanDueAt: json["loan_due_at"],
    attachment: json["attachment"],
    updatedBy: json["updated_by"],
    paymentMethod: json["payment_method"],
    currency: json["currency"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "loan_id": loanId,
    "loan_type": loanType,
    "loan_type_id": loanTypeId,
    "total_expense": totalExpense,
    "status": status,
    "remarks": remarks,
    "description": description,
    "application_date": applicationDate,
    "repayment_from": repaymentFrom,
    "monthly_installment": monthlyInstallment,
    "repayment_amount": repaymentAmount,
    "issue_date": issueDate,
    "loan_purpose": loanPurpose,
    "interest_rate": interestRate,
    "interest_type": interestType,
    "next_interest_amount": nextInterestAmount,
    "loan_due_at": loanDueAt,
    "attachment": attachment,
    "updated_by": updatedBy,
    "payment_method": paymentMethod,
  };
}