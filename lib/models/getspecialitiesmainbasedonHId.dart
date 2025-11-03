import 'package:ysraarogyasri_app/models/getspecialitiesbasedonHId.dart';

class GetSpecialitiesMainBasedonHId {
  final List<GetSpecialitiesBasedonHId>? getspecialitiesbasedonhid;

  GetSpecialitiesMainBasedonHId({
    this.getspecialitiesbasedonhid,
  });

  factory GetSpecialitiesMainBasedonHId.fromJson(List<dynamic> parsedJson) {
    List<GetSpecialitiesBasedonHId> getspecialitiesbasedonhidtemp = [];
    getspecialitiesbasedonhidtemp =
        parsedJson.map((i) => GetSpecialitiesBasedonHId.fromJson(i)).toList();

    return new GetSpecialitiesMainBasedonHId(
        getspecialitiesbasedonhid: getspecialitiesbasedonhidtemp);
  }
}
