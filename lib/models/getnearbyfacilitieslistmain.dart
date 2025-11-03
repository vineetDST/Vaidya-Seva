import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';

class GetNearFacilitiesMain {
  final List<GetNearByOnclickMarkerDetails>? getnearbyfacilitieslist;

  GetNearFacilitiesMain({
    this.getnearbyfacilitieslist,
  });

  factory GetNearFacilitiesMain.fromJson(List<dynamic> parsedJson) {
    List<GetNearByOnclickMarkerDetails> getnearbyfacilitieslisttemp = [];
    getnearbyfacilitieslisttemp = parsedJson
        .map((i) => GetNearByOnclickMarkerDetails.fromJson(i))
        .toList();

    return new GetNearFacilitiesMain(
        getnearbyfacilitieslist: getnearbyfacilitieslisttemp);
  }
}
