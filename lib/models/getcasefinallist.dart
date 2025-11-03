class GetCaseFinalList {
  String? caseId;
  String? name;
  String? healthCardNumber;
  String? hospName;
  String? speciality;
  String? procedureName;
  String? caseStatus;
  String? lastUpdatedDate;

  GetCaseFinalList(
      {this.caseId,
      this.name,
      this.healthCardNumber,
      this.hospName,
      this.speciality,
      this.procedureName,
      this.caseStatus,
      this.lastUpdatedDate});

  GetCaseFinalList.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    name = json['name'];
    healthCardNumber = json['healthCardNumber'];
    hospName = json['hospName'];
    speciality = json['speciality'];
    procedureName = json['procedureName'];
    caseStatus = json['caseStatus'];
    lastUpdatedDate = json['lastUpdatedDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['name'] = this.name;
    data['healthCardNumber'] = this.healthCardNumber;
    data['hospName'] = this.hospName;
    data['speciality'] = this.speciality;
    data['procedureName'] = this.procedureName;
    data['caseStatus'] = this.caseStatus;
    data['lastUpdatedDate'] = this.lastUpdatedDate;
    return data;
  }
}
