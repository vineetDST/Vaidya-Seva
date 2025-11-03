class GetNearByFacilitiesListMain {
  final List<GetNearByFacilityList>? getnearbyfacilitylist;

  GetNearByFacilitiesListMain({
    this.getnearbyfacilitylist,
  });

  factory GetNearByFacilitiesListMain.fromJson(List<dynamic> parsedJson) {
    List<GetNearByFacilityList> getnearbyfacilitylisttemp = [];
    getnearbyfacilitylisttemp =
        parsedJson.map((i) => GetNearByFacilityList.fromJson(i)).toList();

    return new GetNearByFacilitiesListMain(
        getnearbyfacilitylist: getnearbyfacilitylisttemp);
  }
}

class GetNearByFacilityList {
  String? id;
  String? name;

  GetNearByFacilityList({this.id, this.name});

  GetNearByFacilityList.fromJson(Map<String, dynamic> json) {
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
