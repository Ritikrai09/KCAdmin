class AttendanceSummary {
  AttendanceSummary({
    required this.totalPresent,
    required this.totalHolidays,
    required this.totalLeaves,
    required this.totalEarlyLeave,
    required this.totalAbsent,
    required this.totalWorkedHours,
  });

  factory AttendanceSummary.fromJson(dynamic json) {
    return AttendanceSummary(
        totalPresent: json['totalPresent'].toString() ?? "-",
        totalWorkedHours: json['totalWorkedHours'].toString() ?? "-",
        totalHolidays: json['totalHoliday'].toString() ?? "-",
        totalLeaves: json['totalLeave'].toString() ?? "-",
        totalAbsent: json['totalAbsent'].toString() ?? "-",
        totalEarlyLeave: json['halfLeaveDays'] == null
            ? "0"
            : json['halfLeaveDays'].toString() ?? "-");
  }

  String totalPresent;
  String totalWorkedHours;
  String totalHolidays;
  String totalLeaves;
  String totalEarlyLeave;
  String totalAbsent;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['totalPresent'] = totalPresent;
    map['totalWorkedHours'] = totalWorkedHours;
    return map;
  }
}
