import 'package:ysraarogyasri_app/models/hospitalcountrylist.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';

class GetHospitalCountryListMain {
  final List<HospitalCountyMasterList>? gethospitalcountrylist;

  GetHospitalCountryListMain({
    this.gethospitalcountrylist,
  });

  factory GetHospitalCountryListMain.fromJson(List<dynamic> parsedJson) {
    List<HospitalCountyMasterList> gethospitalcountrylisttemp = [];
    gethospitalcountrylisttemp =
        parsedJson.map((i) => HospitalCountyMasterList.fromJson(i)).toList();

    return new GetHospitalCountryListMain(
        gethospitalcountrylist: gethospitalcountrylisttemp);
  }
}
