class VerifyRegisterUHIDandAadhaarandPhonewithOTPRequestModel {
  String? cardnum;
  String? actionty;
  String? otpval;
  String? uhidnum;
  String? mobileNum;

  VerifyRegisterUHIDandAadhaarandPhonewithOTPRequestModel({
    this.cardnum,
    this.actionty,
    this.otpval,
    this.uhidnum,
    this.mobileNum,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': cardnum?.trim(),
      'actionType': actionty?.trim(),
      'otp': otpval?.trim(),
      'uidNo': uhidnum?.trim(),
      'mobileNumber': mobileNum?.trim(),
    };
    return map;
  }
}
