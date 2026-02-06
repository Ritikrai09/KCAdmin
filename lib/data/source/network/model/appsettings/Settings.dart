import 'package:cnattendance/data/source/network/model/dashboard/OfficeTime.dart';

import '../appsettings/Feature.dart';

class Settings {
  Settings({
    required this.attedanceMethod,
    required this.dateInAd,
    required this.addNfc,
    required this.attendance_note,
    required this.employee_location,
    required this.features,
  });

  factory Settings.fromJson(dynamic json) {
    return Settings(
      attedanceMethod: List.from(json['attendance_method']),
      dateInAd: json['date_in_ad'],
      addNfc: json['add_nfc'] ?? true,
      attendance_note: json['attendance_note'] ?? false,
      features:
          (json['features'] as List).map((i) => Feature.fromJson(i)).toList(),
      employee_location: json["employee_location"] != null
          ? json["employee_location"]
          : false,
    );
  }

  List<Feature> features;
  List<String> attedanceMethod;
  bool dateInAd;
  bool addNfc;
  bool attendance_note;
  bool employee_location;
}
