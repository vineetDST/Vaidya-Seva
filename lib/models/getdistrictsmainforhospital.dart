import 'package:ysraarogyasri_app/models/getdistricts.dart';

class GetDistrictMainForHospitals {
  final List<GetDistrictsForHospitals>? getdistricts;

  GetDistrictMainForHospitals({
    this.getdistricts,
  });

  factory GetDistrictMainForHospitals.fromJson(List<dynamic> parsedJson) {
    List<GetDistrictsForHospitals> getdistrictstemp = [];
    getdistrictstemp =
        parsedJson.map((i) => GetDistrictsForHospitals.fromJson(i)).toList();

    return new GetDistrictMainForHospitals(getdistricts: getdistrictstemp);
  }
}

class GetDistrictsForHospitals {
  String? locDesc;
  String? locName;
  String? locType;
  String? parentLocName;
  String? locId;

  GetDistrictsForHospitals(
      {this.locDesc,
      this.locName,
      this.locType,
      this.parentLocName,
      this.locId});

  GetDistrictsForHospitals.fromJson(Map<String, dynamic> json) {
    locDesc = json['locDesc'];
    locName = json['locName'];
    locType = json['locType'];
    parentLocName = json['parentLocName'];
    locId = json['locId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locDesc'] = this.locDesc;
    data['locName'] = this.locName;
    data['locType'] = this.locType;
    data['parentLocName'] = this.parentLocName;
    data['locId'] = this.locId;
    return data;
  }
}
