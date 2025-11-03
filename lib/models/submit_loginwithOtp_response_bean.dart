class SubmitLoginWithOTPResponseModel {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  String? expiresIn;
  String? scope;
  // String userId;
  String? jti;
  String? userName;
  String? uhid;
  String? cardNumber;
  String? apkVersion;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  SubmitLoginWithOTPResponseModel(
      {this.accessToken,
      this.refreshToken,
      this.tokenType,
      this.expiresIn,
      this.scope,
      // this.userId,
      this.jti,
      this.userName,
      this.uhid,
      this.cardNumber,
      this.apkVersion,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  SubmitLoginWithOTPResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    tokenType = json['token_type'];
    expiresIn = json['expires_in'];
    scope = json['scope'];
    // userId = json['userId'];
    jti = json['jti'];
    userName = json['userName'];
    uhid = json['uhid'];
    cardNumber = json['wapCardNo'];
    apkVersion = json['apkVersion'];

    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['refresh_token'] = this.refreshToken;
    data['token_type'] = this.tokenType;
    data['expires_in'] = this.expiresIn;
    data['scope'] = this.scope;
    // data['userId'] = this.userId;
    data['jti'] = this.jti;
    data['userName'] = this.userName;
    data['uhid'] = this.uhid;
    data['cardNumber'] = this.cardNumber;
    data['apkVersion'] = this.apkVersion;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }

  @override
  String toString() {
    return 'SubmitLoginWithOTPResponseModel('
        'accessToken: $accessToken, '
        'refreshToken: $refreshToken, '
        'tokenType: $tokenType, '
        'expiresIn: $expiresIn, '
        'scope: $scope, '
        'jti: $jti, '
        'userName: $userName, '
        'uhid: $uhid, '
        'cardNumber: $cardNumber, '
        'apkVersion: $apkVersion, '
        'timestamp: $timestamp, '
        'ErrorMessage: $ErrorMessage, '
        'details: $details, '
        'code: $code, '
        'error: $error'
        ')';
  }

}
