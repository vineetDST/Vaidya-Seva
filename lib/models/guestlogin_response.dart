class GuestLoginResponseModel {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  String? expiresIn;
  String? scope;
  String? uhid;
  String? jti;
  String? userName;
  String? wapCardNo;
  String? photoFlag;
  String? encodedString;
  String? apkVersion;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  GuestLoginResponseModel(
      {this.accessToken,
      this.refreshToken,
      this.tokenType,
      this.expiresIn,
      this.scope,
      this.uhid,
      this.jti,
      this.userName,
      this.wapCardNo,
      this.photoFlag,
      this.encodedString,
      this.apkVersion,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  GuestLoginResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    tokenType = json['token_type'];
    expiresIn = json['expires_in'];
    scope = json['scope'];
    uhid = json['uhid'];
    jti = json['jti'];
    userName = json['userName'];
    wapCardNo = json['wapCardNo'];
    photoFlag = json['photoflag'];
    encodedString = json['encodedString'];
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
    data['uhid'] = this.uhid;
    data['jti'] = this.jti;
    data['userName'] = this.userName;
    data['wapCardNo'] = this.wapCardNo;
    data['photoflag'] = this.photoFlag;
    data['encodedString'] = this.encodedString;
    data['apkVersion'] = this.apkVersion;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
