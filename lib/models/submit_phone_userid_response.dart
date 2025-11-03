class SubmitPhoneUserIDResponseModel {
  String? message;
  String? txn;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  SubmitPhoneUserIDResponseModel(
      {this.message,
      this.txn,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  SubmitPhoneUserIDResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    txn = json['txn'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['txn'] = this.txn;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
