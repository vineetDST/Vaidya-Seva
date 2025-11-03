import 'package:ysraarogyasri_app/models/getdistricts.dart';

class GetDistrictMainForHealthCamp {
  final List<GetDistrictsForHealthCamp>? getdistricts;

  GetDistrictMainForHealthCamp({
    this.getdistricts,
  });

  factory GetDistrictMainForHealthCamp.fromJson(List<dynamic> parsedJson) {
    List<GetDistrictsForHealthCamp> getdistrictstemp = [];
    getdistrictstemp =
        parsedJson.map((i) => GetDistrictsForHealthCamp.fromJson(i)).toList();

    return new GetDistrictMainForHealthCamp(getdistricts: getdistrictstemp);
  }
}

class GetDistrictsForHealthCamp {
  String? locId;
  String? locType;
  String? parentLocName;
  String? locDesc;
  String? locName;

  GetDistrictsForHealthCamp(
      {this.locId,
      this.locType,
      this.parentLocName,
      this.locDesc,
      this.locName});

  GetDistrictsForHealthCamp.fromJson(Map<String, dynamic> json) {
    locId = json['locId'];
    locType = json['locType'];
    parentLocName = json['parentLocName'];
    locDesc = json['locDesc'];
    locName = json['locName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locId'] = this.locId;
    data['locType'] = this.locType;
    data['parentLocName'] = this.parentLocName;
    data['locDesc'] = this.locDesc;
    data['locName'] = this.locName;
    return data;
  }
}
