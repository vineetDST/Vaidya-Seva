class ProcedurecategoryListMain {
  final List<ProcedurecategoryList>? getprocedurecategorylist;

  ProcedurecategoryListMain({
    this.getprocedurecategorylist,
  });

  factory ProcedurecategoryListMain.fromJson(List<dynamic> parsedJson) {
    List<ProcedurecategoryList> getprocedurecategorylisttemp = [];
    getprocedurecategorylisttemp =
        parsedJson.map((i) => ProcedurecategoryList.fromJson(i)).toList();

    return new ProcedurecategoryListMain(
        getprocedurecategorylist: getprocedurecategorylisttemp);
  }
}

class ProcedurecategoryList {
  String? name;
  String? id;

  ProcedurecategoryList({this.name, this.id});

  ProcedurecategoryList.fromJson(Map<String, dynamic> json) {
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
