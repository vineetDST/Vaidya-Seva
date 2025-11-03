class ProcedureListMain {
  final List<ProcedureList>? getprocedurereslist;

  ProcedureListMain({
    this.getprocedurereslist,
  });

  factory ProcedureListMain.fromJson(List<dynamic> parsedJson) {
    List<ProcedureList> getprocedurereslisttemp = [];
    getprocedurereslisttemp =
        parsedJson.map((i) => ProcedureList.fromJson(i)).toList();

    return new ProcedureListMain(getprocedurereslist: getprocedurereslisttemp);
  }
}

class ProcedureList {
  String? category;
  String? procedureName;
  String? procType;
  String? subCategory;
  String? packageAmount;
  String? aasaraAmount;
  String? asaraFlag;
  String? caseId;

  ProcedureList(
      {this.category,
      this.procedureName,
      this.procType,
      this.subCategory,
      this.packageAmount,
      this.aasaraAmount,
      this.asaraFlag,
      this.caseId});

  ProcedureList.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    procedureName = json['procedureName'];
    procType = json['procType'];
    subCategory = json['subCategory'];
    packageAmount = json['packageAmount'];
    aasaraAmount = json['aasaraAmount'];
    asaraFlag = json['asaraFlag'];
    caseId = json['caseId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category'] = this.category;
    data['procedureName'] = this.procedureName;
    data['procType'] = this.procType;
    data['subCategory'] = this.subCategory;
    data['packageAmount'] = this.packageAmount;
    data['aasaraAmount'] = this.aasaraAmount;
    data['asaraFlag'] = this.asaraFlag;

    return data;
  }
}
