import 'dart:convert';

LeaveLogResponse leaveLogResponseFromJson(String str) =>
    LeaveLogResponse.fromJson(json.decode(str));

String leaveLogResponseToJson(LeaveLogResponse data) =>
    json.encode(data.toJson());

class LeaveLogResponse {
  bool status;
  String message;
  int statusCode;
  List<LeaveLog> data;

  LeaveLogResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory LeaveLogResponse.fromJson(Map<String, dynamic> json) =>
      LeaveLogResponse(
        status: json["status"],
        message: json["message"],
        statusCode: json["status_code"],
        data:
            List<LeaveLog>.from(json["data"].map((x) => LeaveLog.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "status_code": statusCode,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class LeaveLog {
  int step;
  String status;
  String employeeCode;
  String approverName;
  String role;
  String note;
  dynamic approvedAt;

  LeaveLog({
    required this.step,
    required this.status,
    required this.employeeCode,
    required this.approverName,
    required this.role,
    required this.note,
    required this.approvedAt,
  });

  factory LeaveLog.fromJson(Map<String, dynamic> json) => LeaveLog(
        step: json["step"],
        status: json["status"],
        employeeCode: json["employee_code"],
        approverName: json["approver_name"],
        role: json["role"],
        note: json["note"],
        approvedAt: json["approved_at"],
      );

  Map<String, dynamic> toJson() => {
        "step": step,
        "status": status,
        "employee_code": employeeCode,
        "approver_name": approverName,
        "role": role,
        "note": note,
        "approved_at": approvedAt,
      };
}
