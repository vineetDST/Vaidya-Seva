class GetCardFinalList {
  String? name;
  String? relation;
  String? gender;
  String? dateOfBirth;
  String? status;
  String? cardNumber;
  String? photoFlag;
  String? photo;

  String? message;

  GetCardFinalList(
      {this.name,
      this.relation,
      this.gender,
      this.dateOfBirth,
      this.status,
      this.cardNumber,
      this.photoFlag,
      this.photo});

  GetCardFinalList.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    relation = json['relation'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    status = json['status'];
    cardNumber = json['cardNumber'];
    photoFlag = json['photoFlag'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['relation'] = this.relation;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['status'] = this.status;
    data['cardNumber'] = this.cardNumber;
    data['photoflag'] = this.photoFlag;
    data['photo'] = this.photo;
    return data;
  }
}
