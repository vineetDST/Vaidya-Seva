class GetFamilyDetailsMain {
  final List<GetFamilyDetails>? getfamilydetailsmainlist;

  GetFamilyDetailsMain({
    this.getfamilydetailsmainlist,
  });

  factory GetFamilyDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<GetFamilyDetails> getfamilydetailsmainlisttemp = [];
    getfamilydetailsmainlisttemp =
        parsedJson.map((i) => GetFamilyDetails.fromJson(i)).toList();

    return new GetFamilyDetailsMain(
        getfamilydetailsmainlist: getfamilydetailsmainlisttemp);
  }
}

class GetFamilyDetails {
  String? cardNumber;
  String? memberName;

  GetFamilyDetails({this.cardNumber, this.memberName});

  GetFamilyDetails.fromJson(Map<String, dynamic> json) {
    cardNumber = json['cardNumber'];
    memberName = json['memberName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cardNumber'] = this.cardNumber;
    data['memberName'] = this.memberName;
    return data;
  }
}
