import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';

class GetSpecialitiesMain with ChangeNotifier {
  final List<GetSpecialities>? getspecialities;

  GetSpecialitiesMain({
    this.getspecialities,
    void notifyListeners()?,
    // void Function() notifyListeners = () {},
  });

  List<GetSpecialities> hospspecialities = [];

  List<GetSpecialities> get rethospecialities => hospspecialities;

  factory GetSpecialitiesMain.fromJson(List<dynamic> parsedJson) {
    List<GetSpecialities> getspecialitiestemp = [];
    getspecialitiestemp =
        parsedJson.map((i) => GetSpecialities.fromJson(i)).toList();

    return new GetSpecialitiesMain(getspecialities: getspecialitiestemp);
  }
}
