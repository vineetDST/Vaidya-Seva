class LoginResponseModel {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  String? expiresIn;
  String? scope;
  // String userId;
  String? jti;
  // String? userName;
  String? cardNumber;

  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  LoginResponseModel(
      {this.accessToken,
      this.refreshToken,
      this.tokenType,
      this.expiresIn,
      this.scope,
      // this.userId,
      this.jti,
      // this.userName,
      this.cardNumber,
      this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    tokenType = json['token_type'];
    expiresIn = json['expires_in'];
    scope = json['scope'];
    // userId = json['userId'];
    jti = json['jti'];
    // userName = json['userName'];
    cardNumber = json['wapCardNo'];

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
    // data['userName'] = this.userName;
    data['cardNumber'] = this.cardNumber;

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
