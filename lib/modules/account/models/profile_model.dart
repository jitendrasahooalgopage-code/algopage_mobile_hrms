class ProfileModel {
  User? user;
  String? message;

  ProfileModel({this.user, this.message});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? name;
  String? phone;
  int? userId;
  int? departmentId;
  int? designationId;
  int? scheduleId;
  String? firstname;
  String? lastname;
  String? uniqueId;
  String? avatar;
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

  User(
      {this.id,
        this.email,
        this.name,
        this.phone,
        this.userId,
        this.departmentId,
        this.designationId,
        this.scheduleId,
        this.firstname,
        this.lastname,
        this.uniqueId,
        this.avatar,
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

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    name = json['name'];
    phone = json['phone'];
    userId = json['user_id'];
    departmentId = json['department_id'];
    designationId = json['designation_id'];
    scheduleId = json['schedule_id'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    uniqueId = json['unique_id'];
    avatar = json['avatar'];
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
    data['email'] = this.email;
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['user_id'] = this.userId;
    data['department_id'] = this.departmentId;
    data['designation_id'] = this.designationId;
    data['schedule_id'] = this.scheduleId;
    data['firstname'] = this.firstname;
    data['lastname'] = this.lastname;
    data['unique_id'] = this.uniqueId;
    data['avatar'] = this.avatar;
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