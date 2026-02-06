class LoanInstallment {
  LoanInstallment({
    required this.id,
    required this.loan_id,
    required this.interest_amount,
    required this.status,
    required this.currency,
    required this.days_left,
    required this.next_payment_date,
    required this.principal_amount,
  });

  factory LoanInstallment.fromJson(dynamic json) {
    return LoanInstallment(
      id: json['id'],
      loan_id: json['loan_id'].toString() ?? "",
      principal_amount: json['outstanding_amount'].toString() ?? "",
      interest_amount: json['emi'].toString() ?? "",
      status: json['status'].toString() ?? "",
      currency: json['currency'].toString() ?? "",
      days_left: json['days_left'].toString() ?? "",
      next_payment_date: json['next_payment_date'].toString() ?? "",
    );
  }

  int id;
  String loan_id;
  String principal_amount;
  String interest_amount;
  String status;
  String currency;
  String days_left;
  String next_payment_date;
}
