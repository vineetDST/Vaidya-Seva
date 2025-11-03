class LogOutResponseModel {
  String? response;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  LogOutResponseModel(
      {this.response,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  LogOutResponseModel.fromJson(Map<String, dynamic> json) {
    response = json['response'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['response'] = this.response;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
