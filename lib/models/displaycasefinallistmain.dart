import 'package:ysraarogyasri_app/models/getcasefinallist.dart';

class DisplayCaseFinalListMain {
  final List<GetCaseFinalList>? getdisplaycasefinallist;

  DisplayCaseFinalListMain({
    this.getdisplaycasefinallist,
  });

  factory DisplayCaseFinalListMain.fromJson(List<dynamic> parsedJson) {
    List<GetCaseFinalList> getdisplaycasefinallisttemp = [];
    getdisplaycasefinallisttemp =
        parsedJson.map((i) => GetCaseFinalList.fromJson(i)).toList();

    return new DisplayCaseFinalListMain(
        getdisplaycasefinallist: getdisplaycasefinallisttemp);
  }
}
