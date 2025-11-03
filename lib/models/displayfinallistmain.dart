import 'package:ysraarogyasri_app/models/displayfinallist.dart';

class DisplayFinalListMain {
  final List<GetFinalList>? getdisplayfinallist;

  DisplayFinalListMain({
    this.getdisplayfinallist,
  });

  factory DisplayFinalListMain.fromJson(List<dynamic> parsedJson) {
    List<GetFinalList> getdisplayfinallisttemp = [];
    getdisplayfinallisttemp =
        parsedJson.map((i) => GetFinalList.fromJson(i)).toList();

    return new DisplayFinalListMain(
        getdisplayfinallist: getdisplayfinallisttemp);
  }
}
