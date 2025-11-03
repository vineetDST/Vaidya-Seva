class VerifyRegisterUHIDandAadhaarandPhoneRequestModel {
  String? cardnum;
  String? actionty;
  String? uhidnum;
  String? mobileNum;

  VerifyRegisterUHIDandAadhaarandPhoneRequestModel({
    this.cardnum,
    this.actionty,
    this.uhidnum,
    this.mobileNum,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': cardnum?.trim(),
      'actionType': actionty?.trim(),
      'uidNo': uhidnum?.trim(),
      'mobileNumber': mobileNum?.trim(),
    };
    return map;
  }
}
