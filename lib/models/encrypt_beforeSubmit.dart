class EncryptBeforeSubmit {
  String? encryption;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  EncryptBeforeSubmit(
      {this.encryption,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  EncryptBeforeSubmit.fromJson(Map<String, dynamic> json) {
    encryption = json['encryption'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['encryption'] = this.encryption;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
