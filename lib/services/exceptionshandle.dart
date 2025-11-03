class ExceptionHandle {
  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  ExceptionHandle(
      {this.timestamp, this.ErrorMessage, this.details, this.code, this.error});

  ExceptionHandle.fromJson(Map<String, dynamic> json) {
    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
  @override
  String toString() {
    return 'ExceptionHandle('
        'timestamp: $timestamp, '
        'errorMessage: $ErrorMessage, '
        'details: $details, '
        'code: $code, '
        'error: $error'
        ')';
  }

}
