import 'dart:convert';

import 'package:cnattendance/data/source/network/model/meeting/MeetingDomain.dart';
import 'package:cnattendance/data/source/network/model/trainingresponse/trainingresponse.dart';

OfficeCalendarResponse leaveLogResponseFromJson(String str) => OfficeCalendarResponse.fromJson(json.decode(str));

String leaveLogResponseToJson(OfficeCalendarResponse data) => json.encode(data.toJson());

class OfficeCalendarResponse {
  bool status;
  String message;
  int statusCode;
  Data data;

  OfficeCalendarResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    required this.data,
  });

  factory OfficeCalendarResponse.fromJson(Map<String, dynamic> json) => OfficeCalendarResponse(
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
  List<Leave> leaves;
  List<Leave> timeLeaves;
  List<Holiday> holiday;
  List<Birthday> birthdays;
  List<Training> trainings;
  List<Event> events;
  List<MeetingDomain> teamMeeting;

  Data({
    required this.leaves,
    required this.timeLeaves,
    required this.holiday,
    required this.birthdays,
    required this.trainings,
    required this.events,
    required this.teamMeeting,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    leaves: List<Leave>.from(json["leaves"].map((x) => Leave.fromJson(x))),
    timeLeaves: List<Leave>.from(json["timeLeaves"].map((x) => Leave.fromJson(x))),
    holiday: List<Holiday>.from(json["holiday"].map((x) => Holiday.fromJson(x))),
    birthdays: List<Birthday>.from(json["birthdays"].map((x) => Birthday.fromJson(x))),
    trainings: List<Training>.from(json["trainings"].map((x) => Training.fromMap(x))),
    events: List<Event>.from(json["events"].map((x) => Event.fromJson(x))),
    teamMeeting: List<MeetingDomain>.from(json["teamMeeting"].map((x) => MeetingDomain.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "leaves": List<dynamic>.from(leaves.map((x) => x.toJson())),
    "timeLeaves": List<dynamic>.from(timeLeaves.map((x) => x.toJson())),
    "holiday": List<dynamic>.from(holiday.map((x) => x.toJson())),
    "birthdays": List<dynamic>.from(birthdays.map((x) => x.toJson())),
    "events": List<dynamic>.from(events.map((x) => x.toJson())),
    "teamMeeting": List<dynamic>.from(teamMeeting.map((x) => x.toJson())),
  };
}

class Birthday {
  int id;
  String name;
  DateTime dob;
  String post;
  String avatar;

  Birthday({
    required this.id,
    required this.name,
    required this.dob,
    required this.post,
    required this.avatar,
  });

  factory Birthday.fromJson(Map<String, dynamic> json) => Birthday(
    id: json["id"],
    name: json["name"],
    dob: DateTime.parse(json["dob"]),
    post: json["post"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "dob": "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
    "post": post,
    "avatar": avatar,
  };
}

class Event {
  int id;
  String title;
  String description;
  String host;
  String location;
  String startDate;
  String endDate;
  DateTime startDateAd;
  String endDateAd;
  String startTime;
  String endTime;
  String image;
  dynamic createdBy;
  EventCreator creator;
  List<EventUser> eventUsers;
  List<EventDepartment> eventDepartments;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.host,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.startDateAd,
    required this.endDateAd,
    required this.startTime,
    required this.endTime,
    required this.image,
    required this.createdBy,
    required this.creator,
    required this.eventUsers,
    required this.eventDepartments,
  });

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    host: json["host"],
    location: json["location"],
    startDate: json["start_date"],
    endDate: json["end_date"],
    startDateAd: DateTime.parse(json["start_date_ad"]),
    endDateAd: json["end_date_ad"],
    startTime: json["start_time"],
    endTime: json["end_time"],
    image: json["image"],
    createdBy: json["created_by"],
    creator: EventCreator.fromJson(json["creator"]),
    eventUsers: List<EventUser>.from(json["event_users"].map((x) => EventUser.fromJson(x))),
    eventDepartments: List<EventDepartment>.from(json["event_departments"].map((x) => EventDepartment.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "host": host,
    "location": location,
    "start_date": startDate,
    "end_date": endDate,
    "start_date_ad": "${startDateAd.year.toString().padLeft(4, '0')}-${startDateAd.month.toString().padLeft(2, '0')}-${startDateAd.day.toString().padLeft(2, '0')}",
    "end_date_ad": endDateAd,
    "start_time": startTime,
    "end_time": endTime,
    "image": image,
    "created_by": createdBy,
    "creator": creator.toJson(),
    "event_users": List<dynamic>.from(eventUsers.map((x) => x.toJson())),
    "event_departments": List<dynamic>.from(eventDepartments.map((x) => x.toJson())),
  };
}

class EventCreator {
  int id;
  String name;
  String email;
  String username;
  String phone;
  String dob;
  String gender;
  String branch;
  String department;
  String post;
  String avatar;
  String onlineStatus;
  String joiningDate;

  EventCreator({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.branch,
    required this.department,
    required this.post,
    required this.avatar,
    required this.onlineStatus,
    required this.joiningDate,
  });

  factory EventCreator.fromJson(Map<String, dynamic> json) => EventCreator(
    id: json["id"],
    name: json["name"].toString(),
    email: json["email"].toString(),
    username: json["username"].toString(),
    phone: json["phone"].toString(),
    dob: json["dob"].toString(),
    gender: json["gender"].toString(),
    branch: json["branch"].toString(),
    department: json["department"].toString(),
    post: json["post"].toString(),
    avatar: json["avatar"].toString(),
    onlineStatus: json["online_status"].toString(),
    joiningDate: json["joining_date"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "username": username,
    "phone": phone,
    "dob": dob,
    "gender": gender,
    "branch": branch,
    "department": department,
    "post": post,
    "avatar": avatar,
    "online_status": onlineStatus,
    "joining_date": joiningDate,
  };
}

class EventDepartment {
  String id;
  String name;
  String isActive;
  String departmentHead;

  EventDepartment({
    required this.id,
    required this.name,
    required this.isActive,
    required this.departmentHead,
  });

  factory EventDepartment.fromJson(Map<String, dynamic> json) => EventDepartment(
    id: json["id"],
    name: json["name"].toString(),
    isActive: json["is_active"].toString(),
    departmentHead: json["department_head"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "is_active": isActive,
    "department_head": departmentHead,
  };
}

class EventUser {
  String id;
  String name;
  String email;
  String phone;
  String onlineStatus;
  String avatar;
  String post;

  EventUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.onlineStatus,
    required this.avatar,
    required this.post,
  });

  factory EventUser.fromJson(Map<String, dynamic> json) => EventUser(
    id: json["id"],
    name: json["name"].toString(),
    email: json["email"].toString(),
    phone: json["phone"].toString(),
    onlineStatus: json["online_status"].toString(),
    avatar: json["avatar"].toString(),
    post: json["post"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "online_status": onlineStatus,
    "avatar": avatar,
    "post": post,
  };
}

class Holiday {
  int id;
  String event;
  DateTime eventDate;
  String nepaliDate;
  String description;
  bool isPublicHoliday;

  Holiday({
    required this.id,
    required this.event,
    required this.eventDate,
    required this.nepaliDate,
    required this.description,
    required this.isPublicHoliday,
  });

  factory Holiday.fromJson(Map<String, dynamic> json) => Holiday(
    id: json["id"],
    event: json["event"],
    eventDate: DateTime.parse(json["event_date"]),
    nepaliDate: json["nepali_date"],
    description: json["description"],
    isPublicHoliday: json["is_public_holiday"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "event": event,
    "event_date": "${eventDate.year.toString().padLeft(4, '0')}-${eventDate.month.toString().padLeft(2, '0')}-${eventDate.day.toString().padLeft(2, '0')}",
    "nepali_date": nepaliDate,
    "description": description,
    "is_public_holiday": isPublicHoliday,
  };
}

class Leave {
  String leaveId;
  String userId;
  String title;
  String userName;
  String userAvatar;
  String department;
  String post;
  String leaveDays;
  String leaveFrom;
  String leaveTo;
  DateTime? leaveFromAd;
  String? leaveToAd;
  String leaveStatus;
  DateTime? issueDateAd;
  String? issueDate;

  Leave({
    required this.leaveId,
    required this.userId,
    required this.title,
    required this.userName,
    required this.userAvatar,
    required this.department,
    required this.post,
    required this.leaveDays,
    required this.leaveFrom,
    required this.leaveTo,
    this.leaveFromAd,
    this.leaveToAd,
    required this.leaveStatus,
    this.issueDateAd,
    this.issueDate,
  });

  factory Leave.fromJson(Map<String, dynamic> json) => Leave(
    leaveId: json["leave_id"].toString(),
    userId: json["user_id"].toString(),
    title: json["title"].toString(),
    userName: json["user_name"].toString(),
    userAvatar: json["user_avatar"].toString(),
    department: json["department"].toString(),
    post: json["post"].toString(),
    leaveDays: json["leave_days"].toString(),
    leaveFrom: json["leave_from"].toString(),
    leaveTo: json["leave_to"].toString(),
    leaveFromAd: json["leave_from_ad"] == null ? null : DateTime.parse(json["leave_from_ad"]),
    leaveToAd: json["leave_to_ad"].toString(),
    leaveStatus: json["leave_status"].toString(),
    issueDateAd: json["issue_date_ad"] == null ? null : DateTime.parse(json["issue_date_ad"]),
    issueDate: json["issue_date"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "leave_id": leaveId,
    "user_id": userId,
    "title": title,
    "user_name": userName,
    "user_avatar": userAvatar,
    "department": department,
    "post": post,
    "leave_days": leaveDays,
    "leave_from": leaveFrom,
    "leave_to": leaveTo,
    "leave_from_ad": leaveFromAd?.toIso8601String(),
    "leave_to_ad": leaveToAd,
    "leave_status": leaveStatus,
    "issue_date_ad": "${issueDateAd!.year.toString().padLeft(4, '0')}-${issueDateAd!.month.toString().padLeft(2, '0')}-${issueDateAd!.day.toString().padLeft(2, '0')}",
    "issue_date": issueDate,
  };
}
