class AttendanceStatus {
  bool? success;
  String? message;
  AttendanceStatusData? data;
  String? timestamp;

  AttendanceStatus({this.success, this.message, this.data, this.timestamp});

  AttendanceStatus.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new AttendanceStatusData.fromJson(json['data']) : null;
    timestamp = json['timestamp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['timestamp'] = this.timestamp;
    return data;
  }
}

class AttendanceStatusData {
  bool? isCheckedIn;
  ActiveSession? activeSession;

  AttendanceStatusData({this.isCheckedIn, this.activeSession});

  AttendanceStatusData.fromJson(Map<String, dynamic> json) {
    isCheckedIn = json['is_checked_in'];
    activeSession = json['active_session'] != null
        ? new ActiveSession.fromJson(json['active_session'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['is_checked_in'] = this.isCheckedIn;
    if (this.activeSession != null) {
      data['active_session'] = this.activeSession!.toJson();
    }
    return data;
  }
}

class ActiveSession {
  int? logId;
  String? checkinAt;
  String? checkinStatus;
  String? checkinAddress;
  Location? location;

  ActiveSession(
      {this.logId,
        this.checkinAt,
        this.checkinStatus,
        this.checkinAddress,
        this.location});

  ActiveSession.fromJson(Map<String, dynamic> json) {
    logId = json['log_id'];
    checkinAt = json['checkin_at'];
    checkinStatus = json['checkin_status'];
    checkinAddress = json['checkin_address'];
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['log_id'] = this.logId;
    data['checkin_at'] = this.checkinAt;
    data['checkin_status'] = this.checkinStatus;
    data['checkin_address'] = this.checkinAddress;
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    return data;
  }
}

class Location {
  double? latitude;
  double? longitude;

  Location({this.latitude, this.longitude});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    return data;
  }
}