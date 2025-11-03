import 'package:ysraarogyasri_app/models/getcardfinallist.dart';

class DisplayCardFinalListMain {
  final List<GetCardFinalList>? getdisplaycardfinallist;

  DisplayCardFinalListMain({
    this.getdisplaycardfinallist,
  });

  factory DisplayCardFinalListMain.fromJson(List<dynamic> parsedJson) {
    List<GetCardFinalList> getdisplaycardfinallisttemp = [];
    getdisplaycardfinallisttemp =
        parsedJson.map((i) => GetCardFinalList.fromJson(i)).toList();

    return new DisplayCardFinalListMain(
        getdisplaycardfinallist: getdisplaycardfinallisttemp);
  }
}
