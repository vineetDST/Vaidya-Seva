import 'package:ysraarogyasri_app/models/getdistricts.dart';

class GetDistrictMain {
  final List<GetDistricts>? getdistricts;

  GetDistrictMain({
    this.getdistricts,
  });

  factory GetDistrictMain.fromJson(List<dynamic> parsedJson) {
    List<GetDistricts> getdistrictstemp = [];
    getdistrictstemp = parsedJson.map((i) => GetDistricts.fromJson(i)).toList();

    return new GetDistrictMain(getdistricts: getdistrictstemp);
  }
}
