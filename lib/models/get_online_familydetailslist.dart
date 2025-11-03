class GetOnlineFamilyDetailsDetailsMain {
  final List<GetOnlineFamilyDetails>? getonlinefamilydetailsmainlist;

  GetOnlineFamilyDetailsDetailsMain({
    this.getonlinefamilydetailsmainlist,
  });

  factory GetOnlineFamilyDetailsDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<GetOnlineFamilyDetails> getonlinefamilydetailsmainlisttemp = [];
    getonlinefamilydetailsmainlisttemp =
        parsedJson.map((i) => GetOnlineFamilyDetails.fromJson(i)).toList();

    return new GetOnlineFamilyDetailsDetailsMain(
        getonlinefamilydetailsmainlist: getonlinefamilydetailsmainlisttemp);
  }
}

class GetOnlineFamilyDetails {
  String? cardNumber;
  String? hospName;
  String? doa;
  String? patientName;
  String? employeeId;
  String? employeeName;
  String? crtDate;
  String? mrId;

  GetOnlineFamilyDetails(
      {this.cardNumber,
      this.hospName,
      this.doa,
      this.patientName,
      this.employeeId,
      this.employeeName,
      this.crtDate,
      this.mrId});

  GetOnlineFamilyDetails.fromJson(Map<String, dynamic> json) {
    cardNumber = json['cardNumber'];
    hospName = json['hospName'];
    doa = json['doa'];
    patientName = json['patientName'];
    employeeId = json['employeeId'];
    employeeName = json['employeeName'];
    crtDate = json['crtDate'];
    mrId = json['mrId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cardNumber'] = this.cardNumber;
    data['hospName'] = this.hospName;
    data['doa'] = this.doa;
    data['patientName'] = this.patientName;
    data['employeeId'] = this.employeeId;
    data['employeeName'] = this.employeeName;
    data['crtDate'] = this.crtDate;
    data['mrId'] = this.mrId;
    return data;
  }
}
