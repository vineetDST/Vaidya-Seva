class ProcedureTypeListMain {
  final List<ProcedureTypeList>? getprocedurecategorylist;

  ProcedureTypeListMain({
    this.getprocedurecategorylist,
  });

  factory ProcedureTypeListMain.fromJson(List<dynamic> parsedJson) {
    List<ProcedureTypeList> getprocedurecategorylisttemp = [];
    getprocedurecategorylisttemp =
        parsedJson.map((i) => ProcedureTypeList.fromJson(i)).toList();

    return new ProcedureTypeListMain(
        getprocedurecategorylist: getprocedurecategorylisttemp);
  }
}

class ProcedureTypeList {
  String? name;
  String? id;

  ProcedureTypeList({this.name, this.id});

  ProcedureTypeList.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['id'] = this.id;
    return data;
  }
}
