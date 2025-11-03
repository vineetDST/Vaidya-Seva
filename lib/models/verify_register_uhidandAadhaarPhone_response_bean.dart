class VerifyRegisterUHIDandAadhaarPhoneResponseModel {
  String? message;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  VerifyRegisterUHIDandAadhaarPhoneResponseModel(
      {this.message,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  VerifyRegisterUHIDandAadhaarPhoneResponseModel.fromJson(
      Map<String, dynamic> json) {
    message = json['message'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
