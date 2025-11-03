class ProceduresubcategoryListMain {
  final List<ProceduresubcategoryList>? getproceduresubcategorylist;

  ProceduresubcategoryListMain({
    this.getproceduresubcategorylist,
  });

  factory ProceduresubcategoryListMain.fromJson(List<dynamic> parsedJson) {
    List<ProceduresubcategoryList> getproceduresubcategorylisttemp = [];
    getproceduresubcategorylisttemp =
        parsedJson.map((i) => ProceduresubcategoryList.fromJson(i)).toList();

    return new ProceduresubcategoryListMain(
        getproceduresubcategorylist: getproceduresubcategorylisttemp);
  }
}

class ProceduresubcategoryList {
  String? name;
  String? id;

  ProceduresubcategoryList({this.name, this.id});

  ProceduresubcategoryList.fromJson(Map<String, dynamic> json) {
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
