class LoginRequestModel {
  String? cardnum;
  String? actionty;

  LoginRequestModel({
    this.cardnum,
    this.actionty,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'houseHoldCardNo': cardnum?.trim(),
      'actionType': actionty?.trim(),
    };
    return map;
  }
}
