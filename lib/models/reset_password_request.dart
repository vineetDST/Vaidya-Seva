class ResetPasswordRequestModel {
  String? userName;
  String? password;

  ResetPasswordRequestModel({
    this.userName,
    this.password,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'userName': userName?.trim(),
      'password': password?.trim(),
    };
    return map;
  }
}
