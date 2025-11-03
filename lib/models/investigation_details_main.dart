class GetInvestigationDetailsMain {
  final List<GetInvestigationDetails>? getinvestigationdetailsmainlist;

  GetInvestigationDetailsMain({
    this.getinvestigationdetailsmainlist,
  });

  factory GetInvestigationDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<GetInvestigationDetails> getinvestigationdetailsmainlisttemp = [];
    getinvestigationdetailsmainlisttemp =
        parsedJson.map((i) => GetInvestigationDetails.fromJson(i)).toList();

    return new GetInvestigationDetailsMain(
        getinvestigationdetailsmainlist: getinvestigationdetailsmainlisttemp);
  }
}

class GetInvestigationDetails {
  String? caseNum;
  String? investName; //investigationname
  String? investDocLink; //attachmentname
  String? investDocName; //storage path
  String? investDoc; //attachment

  GetInvestigationDetails(
      {this.caseNum,
      this.investName,
      this.investDocLink,
      this.investDocName,
      this.investDoc});

  GetInvestigationDetails.fromJson(Map<String, dynamic> json) {
    caseNum = json['caseNum'];
    investName = json['investName'];
    investDocLink = json['investDocLink'];
    investDocName = json['investDocName'];
    investDoc = json['investDoc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseNum'] = this.caseNum;
    data['investName'] = this.investName;
    data['investDocLink'] = this.investDocLink;
    data['investDocName'] = this.investDocName;
    data['investDoc'] = this.investDoc;
    return data;
  }
}
