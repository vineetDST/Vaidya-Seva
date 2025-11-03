class VerifyRegisterUHIDandAadhaarRequestModel {
  String? cardnum;
  String? actionty;
  String? uhidnum;

  VerifyRegisterUHIDandAadhaarRequestModel({
    this.cardnum,
    this.actionty,
    this.uhidnum,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': cardnum?.trim(),
      'actionType': actionty?.trim(),
      'uidNo': uhidnum?.trim(),
    };
    return map;
  }
}
