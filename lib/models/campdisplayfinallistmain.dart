import 'package:ysraarogyasri_app/models/displayfinallist.dart';

class CampDisplayFinalListMain {
  final List<CampDisplayList>? getdisplayfinallist;

  CampDisplayFinalListMain({
    this.getdisplayfinallist,
  });

  factory CampDisplayFinalListMain.fromJson(List<dynamic> parsedJson) {
    List<CampDisplayList> getdisplayfinallisttemp = [];
    getdisplayfinallisttemp =
        parsedJson.map((i) => CampDisplayList.fromJson(i)).toList();

    return new CampDisplayFinalListMain(
        getdisplayfinallist: getdisplayfinallisttemp);
  }
}

class CampDisplayList {
  String? mandal;
  Null locName;
  String? hospital;
  String? venue;
  String? healthCampDate;
  String? healthCampId;
  String? healthCampSpecality;
  Null hosid;
  String? place;

  CampDisplayList(
      {this.mandal,
      this.locName,
      this.hospital,
      this.venue,
      this.healthCampDate,
      this.healthCampId,
      this.healthCampSpecality,
      this.hosid,
      this.place});

  CampDisplayList.fromJson(Map<String, dynamic> json) {
    mandal = json['mandal'];
    locName = json['locName'];
    hospital = json['hospital'];
    venue = json['venue'];
    healthCampDate = json['healthCampDate'];
    healthCampId = json['healthCampId'];
    healthCampSpecality = json['healthCampSpecality'];
    hosid = json['hosid'];
    place = json['place'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mandal'] = this.mandal;
    data['locName'] = this.locName;
    data['hospital'] = this.hospital;
    data['venue'] = this.venue;
    data['healthCampDate'] = this.healthCampDate;
    data['healthCampId'] = this.healthCampId;
    data['healthCampSpecality'] = this.healthCampSpecality;
    data['hosid'] = this.hosid;
    data['place'] = this.place;
    return data;
  }
}
