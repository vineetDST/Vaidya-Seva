class ProcedureFilterListMain {
  final List<ProcedureFilterList>? getprocedureresfilterlist;

  ProcedureFilterListMain({
    this.getprocedureresfilterlist,
  });

  factory ProcedureFilterListMain.fromJson(List<dynamic> parsedJson) {
    List<ProcedureFilterList> getprocedureresfilterlisttemp = [];
    getprocedureresfilterlisttemp =
        parsedJson.map((i) => ProcedureFilterList.fromJson(i)).toList();

    return new ProcedureFilterListMain(
        getprocedureresfilterlist: getprocedureresfilterlisttemp);
  }
}

class ProcedureFilterList {
  String? category;
  String? procedureName;
  String? procType;
  String? subCategory;
  String? packageAmount;
  String? aasaraAmount;
  String? asaraFlag;
  String? caseId;

  ProcedureFilterList(
      {this.category,
      this.procedureName,
      this.procType,
      this.subCategory,
      this.packageAmount,
      this.aasaraAmount,
      this.asaraFlag,
      this.caseId});

  ProcedureFilterList.fromJson(Map<String, dynamic> json) {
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
