class GuestLoginRequestModel {
  String? usernameval;

  GuestLoginRequestModel({
    this.usernameval,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'userName': usernameval?.trim(),
    };
    return map;
  }
}
