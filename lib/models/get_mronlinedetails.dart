class GetMrOnlineDetailsMain {
  final List<GetMrOnlineDetails>? getmronlinedetailsmainlist;

  GetMrOnlineDetailsMain({
    this.getmronlinedetailsmainlist,
  });

  factory GetMrOnlineDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<GetMrOnlineDetails> getmronlinedetailsmainlisttemp = [];
    getmronlinedetailsmainlisttemp =
        parsedJson.map((i) => GetMrOnlineDetails.fromJson(i)).toList();

    return new GetMrOnlineDetailsMain(
        getmronlinedetailsmainlist: getmronlinedetailsmainlisttemp);
  }
}

class GetMrOnlineDetails {
  String? cardNumber;
  String? hospName;
  String? doa;
  String? patientName;
  String? employeeId;
  String? employeeName;
  String? crtDate;
  String? mrId;

  GetMrOnlineDetails(
      {this.cardNumber,
      this.hospName,
      this.doa,
      this.patientName,
      this.employeeId,
      this.employeeName,
      this.crtDate,
      this.mrId});

  GetMrOnlineDetails.fromJson(Map<String, dynamic> json) {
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
