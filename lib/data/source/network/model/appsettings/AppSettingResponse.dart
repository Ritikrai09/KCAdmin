import 'Settings.dart';

class AppSettingsResponse {
  AppSettingsResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory AppSettingsResponse.fromJson(dynamic json) {
    return AppSettingsResponse(
        status: json['status'],
        message : json['message'],
        statusCode : json['status_code'],
        data : Settings.fromJson(json['data'])
    );
  }

  bool status;
  String message;
  int statusCode;
  Settings data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    map['status_code'] = statusCode;
    return map;
  }
}
