class SubmitUHIDAadhaarRequestModel {
  String? houseHoldCardNo;
  String? actionType;

  SubmitUHIDAadhaarRequestModel({
    this.houseHoldCardNo,
    this.actionType,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': houseHoldCardNo?.trim(),
      'actionType': actionType?.trim(),
    };
    return map;
  }
}
