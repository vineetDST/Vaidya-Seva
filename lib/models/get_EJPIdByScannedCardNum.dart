class GetEJPIdByScannedCardNum {
  String? message;
  int? code;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  String? error;

  GetEJPIdByScannedCardNum(
      {this.message,
      this.code,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.error});

  GetEJPIdByScannedCardNum.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    code = json['code'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['code'] = this.code;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['error'] = this.error;
    return data;
  }
}
