class LeaveListModel {
  bool? status;
  AllLeavesData? data;

  LeaveListModel({this.status, this.data});

  LeaveListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new AllLeavesData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class AllLeavesData {
  int? currentPage;
  List<LeavesData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  AllLeavesData(
      {this.currentPage,
        this.data,
        this.firstPageUrl,
        this.from,
        this.lastPage,
        this.lastPageUrl,
        this.links,
        this.nextPageUrl,
        this.path,
        this.perPage,
        this.prevPageUrl,
        this.to,
        this.total});

  AllLeavesData.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <LeavesData>[];
      json['data'].forEach((v) {
        data!.add(new LeavesData.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(new Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = this.firstPageUrl;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    data['last_page_url'] = this.lastPageUrl;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = this.nextPageUrl;
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['prev_page_url'] = this.prevPageUrl;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}

class LeavesData {
  int? id;
  int? employeeId;
  String? title;
  String? startDate;
  String? endDate;
  int? leaveType;
  String? leaveReason;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? currentApproverId;
  int? currentLevel;
  Employee? employee;
  CurrentApprover? currentApprover;

  LeavesData(
      {this.id,
        this.employeeId,
        this.title,
        this.startDate,
        this.endDate,
        this.leaveType,
        this.leaveReason,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.currentApproverId,
        this.currentLevel,
        this.employee,
        this.currentApprover});

  LeavesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    title = json['title'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    leaveType = json['leave_type'];
    leaveReason = json['leave_reason'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currentApproverId = json['current_approver_id'];
    currentLevel = json['current_level'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    currentApprover = json['current_approver'] != null
        ? new CurrentApprover.fromJson(json['current_approver'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employee_id'] = this.employeeId;
    data['title'] = this.title;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['leave_type'] = this.leaveType;
    data['leave_reason'] = this.leaveReason;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['current_approver_id'] = this.currentApproverId;
    data['current_level'] = this.currentLevel;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.currentApprover != null) {
      data['current_approver'] = this.currentApprover!.toJson();
    }
    return data;
  }
}

class Employee {
  int? id;
  int? userId;
  int? departmentId;
  int? designationId;
  int? scheduleId;
  String? firstname;
  String? lastname;
  String? uniqueId;
  String? avatar;
  String? email;
  String? phone;
  String? address;
  String? dob;
  int? gender;
  int? religion;
  int? marital;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? aadhaarCard;
  String? panCard;
  String? matricCertificate;
  String? plusTwoCertificate;
  String? bachelorDegreeCertificate;
  String? masterDegreeCertificate;
  String? addressProof;
  String? lastCompanyReleaseLetter;
  String? lastCompanyOfferLetter;
  String? salarySlip1;
  String? salarySlip2;
  String? salarySlip3;
  String? bankPassbookPage;

  Employee(
      {this.id,
        this.userId,
        this.departmentId,
        this.designationId,
        this.scheduleId,
        this.firstname,
        this.lastname,
        this.uniqueId,
        this.avatar,
        this.email,
        this.phone,
        this.address,
        this.dob,
        this.gender,
        this.religion,
        this.marital,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.aadhaarCard,
        this.panCard,
        this.matricCertificate,
        this.plusTwoCertificate,
        this.bachelorDegreeCertificate,
        this.masterDegreeCertificate,
        this.addressProof,
        this.lastCompanyReleaseLetter,
        this.lastCompanyOfferLetter,
        this.salarySlip1,
        this.salarySlip2,
        this.salarySlip3,
        this.bankPassbookPage});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    departmentId = json['department_id'];
    designationId = json['designation_id'];
    scheduleId = json['schedule_id'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    uniqueId = json['unique_id'];
    avatar = json['avatar'];
    email = json['email'];
    phone = json['phone'];
    address = json['address'];
    dob = json['dob'];
    gender = json['gender'];
    religion = json['religion'];
    marital = json['marital'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    aadhaarCard = json['aadhaar_card'];
    panCard = json['pan_card'];
    matricCertificate = json['matric_certificate'];
    plusTwoCertificate = json['plus_two_certificate'];
    bachelorDegreeCertificate = json['bachelor_degree_certificate'];
    masterDegreeCertificate = json['master_degree_certificate'];
    addressProof = json['address_proof'];
    lastCompanyReleaseLetter = json['last_company_release_letter'];
    lastCompanyOfferLetter = json['last_company_offer_letter'];
    salarySlip1 = json['salary_slip_1'];
    salarySlip2 = json['salary_slip_2'];
    salarySlip3 = json['salary_slip_3'];
    bankPassbookPage = json['bank_passbook_page'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['department_id'] = this.departmentId;
    data['designation_id'] = this.designationId;
    data['schedule_id'] = this.scheduleId;
    data['firstname'] = this.firstname;
    data['lastname'] = this.lastname;
    data['unique_id'] = this.uniqueId;
    data['avatar'] = this.avatar;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['religion'] = this.religion;
    data['marital'] = this.marital;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['aadhaar_card'] = this.aadhaarCard;
    data['pan_card'] = this.panCard;
    data['matric_certificate'] = this.matricCertificate;
    data['plus_two_certificate'] = this.plusTwoCertificate;
    data['bachelor_degree_certificate'] = this.bachelorDegreeCertificate;
    data['master_degree_certificate'] = this.masterDegreeCertificate;
    data['address_proof'] = this.addressProof;
    data['last_company_release_letter'] = this.lastCompanyReleaseLetter;
    data['last_company_offer_letter'] = this.lastCompanyOfferLetter;
    data['salary_slip_1'] = this.salarySlip1;
    data['salary_slip_2'] = this.salarySlip2;
    data['salary_slip_3'] = this.salarySlip3;
    data['bank_passbook_page'] = this.bankPassbookPage;
    return data;
  }
}

class CurrentApprover {
  int? id;
  int? userId;
  int? departmentId;
  int? designationId;
  int? scheduleId;
  String? firstname;
  String? lastname;
  String? uniqueId;
  String? avatar;
  String? email;
  String? phone;
  String? address;
  String? dob;
  int? gender;
  int? religion;
  int? marital;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? aadhaarCard;
  String? panCard;
  String? matricCertificate;
  String? plusTwoCertificate;
  String? bachelorDegreeCertificate;
  String? masterDegreeCertificate;
  String? addressProof;
  String? lastCompanyReleaseLetter;
  String? lastCompanyOfferLetter;
  String? salarySlip1;
  String? salarySlip2;
  String? salarySlip3;
  String? bankPassbookPage;

  CurrentApprover(
      {this.id,
        this.userId,
        this.departmentId,
        this.designationId,
        this.scheduleId,
        this.firstname,
        this.lastname,
        this.uniqueId,
        this.avatar,
        this.email,
        this.phone,
        this.address,
        this.dob,
        this.gender,
        this.religion,
        this.marital,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.aadhaarCard,
        this.panCard,
        this.matricCertificate,
        this.plusTwoCertificate,
        this.bachelorDegreeCertificate,
        this.masterDegreeCertificate,
        this.addressProof,
        this.lastCompanyReleaseLetter,
        this.lastCompanyOfferLetter,
        this.salarySlip1,
        this.salarySlip2,
        this.salarySlip3,
        this.bankPassbookPage});

  CurrentApprover.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    departmentId = json['department_id'];
    designationId = json['designation_id'];
    scheduleId = json['schedule_id'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    uniqueId = json['unique_id'];
    avatar = json['avatar'];
    email = json['email'];
    phone = json['phone'];
    address = json['address'];
    dob = json['dob'];
    gender = json['gender'];
    religion = json['religion'];
    marital = json['marital'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    aadhaarCard = json['aadhaar_card'];
    panCard = json['pan_card'];
    matricCertificate = json['matric_certificate'];
    plusTwoCertificate = json['plus_two_certificate'];
    bachelorDegreeCertificate = json['bachelor_degree_certificate'];
    masterDegreeCertificate = json['master_degree_certificate'];
    addressProof = json['address_proof'];
    lastCompanyReleaseLetter = json['last_company_release_letter'];
    lastCompanyOfferLetter = json['last_company_offer_letter'];
    salarySlip1 = json['salary_slip_1'];
    salarySlip2 = json['salary_slip_2'];
    salarySlip3 = json['salary_slip_3'];
    bankPassbookPage = json['bank_passbook_page'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['department_id'] = this.departmentId;
    data['designation_id'] = this.designationId;
    data['schedule_id'] = this.scheduleId;
    data['firstname'] = this.firstname;
    data['lastname'] = this.lastname;
    data['unique_id'] = this.uniqueId;
    data['avatar'] = this.avatar;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['religion'] = this.religion;
    data['marital'] = this.marital;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['aadhaar_card'] = this.aadhaarCard;
    data['pan_card'] = this.panCard;
    data['matric_certificate'] = this.matricCertificate;
    data['plus_two_certificate'] = this.plusTwoCertificate;
    data['bachelor_degree_certificate'] = this.bachelorDegreeCertificate;
    data['master_degree_certificate'] = this.masterDegreeCertificate;
    data['address_proof'] = this.addressProof;
    data['last_company_release_letter'] = this.lastCompanyReleaseLetter;
    data['last_company_offer_letter'] = this.lastCompanyOfferLetter;
    data['salary_slip_1'] = this.salarySlip1;
    data['salary_slip_2'] = this.salarySlip2;
    data['salary_slip_3'] = this.salarySlip3;
    data['bank_passbook_page'] = this.bankPassbookPage;
    return data;
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['label'] = this.label;
    data['active'] = this.active;
    return data;
  }
}