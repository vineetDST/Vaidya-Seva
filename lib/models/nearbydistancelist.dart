class GetNearByDistanceListMain {
  final List<GetNearByDistanceList>? getnearbydistancelist;

  GetNearByDistanceListMain({
    this.getnearbydistancelist,
  });

  factory GetNearByDistanceListMain.fromJson(List<dynamic> parsedJson) {
    List<GetNearByDistanceList> getnearbydistancelisttemp = [];
    getnearbydistancelisttemp =
        parsedJson.map((i) => GetNearByDistanceList.fromJson(i)).toList();

    return new GetNearByDistanceListMain(
        getnearbydistancelist: getnearbydistancelisttemp);
  }
}

class GetNearByDistanceList {
  String? id;
  String? name;

  GetNearByDistanceList({this.id, this.name});

  GetNearByDistanceList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
