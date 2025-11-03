class HospitalContactNumber {
  String? message;
  String? details;
  String? MitraName;
  String? mobileNo;

  HospitalContactNumber(
      {this.message, this.details, this.MitraName, this.mobileNo});

  factory HospitalContactNumber.fromJson(Map<String, dynamic> json) {
    return HospitalContactNumber(
      message: json["message"] != null ? json["message"] : "",
      details: json["details"] != null ? json["details"] : "",
      MitraName: json["MitraName"] != null ? json["MitraName"] : "",
      mobileNo: json["mobileNo"] != null ? json["mobileNo"] : "",
    );
  }
}
