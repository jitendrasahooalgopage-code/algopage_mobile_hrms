class AttendanceHistoryModel {
  bool? success;
  String? message;
  AttendanceHistoryData? data;
  String? timestamp;

  AttendanceHistoryModel({
    this.success,
    this.message,
    this.data,
    this.timestamp,
  });

  AttendanceHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null
        ? new AttendanceHistoryData.fromJson(json['data'])
        : null;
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

class AttendanceHistoryData {
  Filters? filters;
  Summary? summary;
  List<Records>? records;
  Pagination? pagination;

  AttendanceHistoryData({
    this.filters,
    this.summary,
    this.records,
    this.pagination,
  });

  AttendanceHistoryData.fromJson(Map<String, dynamic> json) {
    filters = json['filters'] != null
        ? new Filters.fromJson(json['filters'])
        : null;
    summary = json['summary'] != null
        ? new Summary.fromJson(json['summary'])
        : null;
    if (json['records'] != null) {
      records = <Records>[];
      json['records'].forEach((v) {
        records!.add(new Records.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.filters != null) {
      data['filters'] = this.filters!.toJson();
    }
    if (this.summary != null) {
      data['summary'] = this.summary!.toJson();
    }
    if (this.records != null) {
      data['records'] = this.records!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    return data;
  }
}

class Filters {
  DateRange? dateRange;
  String? status;

  Filters({this.dateRange, this.status});

  Filters.fromJson(Map<String, dynamic> json) {
    dateRange = json['date_range'] != null
        ? DateRange.fromJson(json['date_range'])
        : null;

    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (dateRange != null) {
      data['date_range'] = dateRange!.toJson();
    }
    data['status'] = status;
    return data;
  }
}

class DateRange {
  String? from;
  String? to;

  DateRange({this.from, this.to});

  DateRange.fromJson(Map<String, dynamic> json) {
    from = json['from'];
    to = json['to'];
  }

  Map<String, dynamic> toJson() {
    return {'from': from, 'to': to};
  }
}

class Summary {
  int? totalRecords;
  String? totalTime;
  String? totalTimeLabel;

  Summary({this.totalRecords, this.totalTime, this.totalTimeLabel});

  Summary.fromJson(Map<String, dynamic> json) {
    totalRecords = json['total_records'];
    totalTime = json['total_time'];
    totalTimeLabel = json['total_time_label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_records'] = this.totalRecords;
    data['total_time'] = this.totalTime;
    data['total_time_label'] = this.totalTimeLabel;
    return data;
  }
}

class Records {
  int? logId;
  String? status;
  String? checkinAt;
  String? checkoutAt;
  String? sessionDuration;
  String? checkinStatus;
  String? checkoutStatus;
  CheckinLocation? checkinLocation;
  CheckinLocation? checkoutLocation;
  Device? device;
  String? ipAddress;

  Records({
    this.logId,
    this.status,
    this.checkinAt,
    this.checkoutAt,
    this.sessionDuration,
    this.checkinStatus,
    this.checkoutStatus,
    this.checkinLocation,
    this.checkoutLocation,
    this.device,
    this.ipAddress,
  });

  Records.fromJson(Map<String, dynamic> json) {
    logId = json['log_id'];
    status = json['status'];
    checkinAt = json['checkin_at'];
    checkoutAt = json['checkout_at'];
    sessionDuration = json['session_duration'];
    checkinStatus = json['checkin_status'];
    checkoutStatus = json['checkout_status'];
    checkinLocation = json['checkin_location'] != null
        ? new CheckinLocation.fromJson(json['checkin_location'])
        : null;
    checkoutLocation = json['checkout_location'] != null
        ? new CheckinLocation.fromJson(json['checkout_location'])
        : null;
    device = json['device'] != null
        ? new Device.fromJson(json['device'])
        : null;
    ipAddress = json['ip_address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['log_id'] = this.logId;
    data['status'] = this.status;
    data['checkin_at'] = this.checkinAt;
    data['checkout_at'] = this.checkoutAt;
    data['session_duration'] = this.sessionDuration;
    data['checkin_status'] = this.checkinStatus;
    data['checkout_status'] = this.checkoutStatus;
    if (this.checkinLocation != null) {
      data['checkin_location'] = this.checkinLocation!.toJson();
    }
    if (this.checkoutLocation != null) {
      data['checkout_location'] = this.checkoutLocation!.toJson();
    }
    if (this.device != null) {
      data['device'] = this.device!.toJson();
    }
    data['ip_address'] = this.ipAddress;
    return data;
  }
}

class CheckinLocation {
  double? latitude;
  double? longitude;
  String? address;

  CheckinLocation({this.latitude, this.longitude, this.address});

  CheckinLocation.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['address'] = this.address;
    return data;
  }
}

class Device {
  String? type;
  String? browser;
  String? platform;

  Device({this.type, this.browser, this.platform});

  Device.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    browser = json['browser'];
    platform = json['platform'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['browser'] = this.browser;
    data['platform'] = this.platform;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? perPage;
  int? total;
  int? lastPage;
  bool? hasMore;

  Pagination({
    this.currentPage,
    this.perPage,
    this.total,
    this.lastPage,
    this.hasMore,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    perPage = json['per_page'];
    total = json['total'];
    lastPage = json['last_page'];
    hasMore = json['has_more'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    data['per_page'] = this.perPage;
    data['total'] = this.total;
    data['last_page'] = this.lastPage;
    data['has_more'] = this.hasMore;
    return data;
  }
}
