import 'package:ysraarogyasri_app/models/hospitalcountrylist.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';

class GetMandalListMain {
  final List<MandalMasterList>? gemandallistmain;

  GetMandalListMain({
    this.gemandallistmain,
  });

  factory GetMandalListMain.fromJson(List<dynamic> parsedJson) {
    List<MandalMasterList> gemandallistmaintemp = [];
    gemandallistmaintemp =
        parsedJson.map((i) => MandalMasterList.fromJson(i)).toList();

    return new GetMandalListMain(gemandallistmain: gemandallistmaintemp);
  }
}

class MandalMasterList {
  String? mandalId;
  String? lgdCode;
  String? parentLocName;
  String? mandalName;

  MandalMasterList(
      {this.mandalId, this.lgdCode, this.parentLocName, this.mandalName});

  MandalMasterList.fromJson(Map<String, dynamic> json) {
    mandalId = json['mandalId'];
    lgdCode = json['lgdCode'];
    parentLocName = json['parentLocName'];
    mandalName = json['mandalName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mandalId'] = this.mandalId;
    data['lgdCode'] = this.lgdCode;
    data['parentLocName'] = this.parentLocName;
    data['mandalName'] = this.mandalName;
    return data;
  }
}
