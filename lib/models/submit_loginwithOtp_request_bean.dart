class SubmitLoginWithOTPRequestModel {
  String? cardnum;
  String? actionty;
  String? otpval;

  SubmitLoginWithOTPRequestModel({
    this.cardnum,
    this.actionty,
    this.otpval,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': cardnum?.trim(),
      'actionType': actionty?.trim(),
      'otp': otpval?.trim(),
    };
    return map;
  }
}
