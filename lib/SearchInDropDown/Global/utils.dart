import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';

import '../../models/GetMandalListMain.dart';

class Utils {
  static int ascendingSortforspecialities(
          GetSpecialities s1, GetSpecialities s2) =>
      s1.disMainName!.compareTo(s2.disMainName!);

  static int ascendingSortforhealthcampdists(
          GetDistrictsForHealthCamp D1, GetDistrictsForHealthCamp D2) =>
      D1.locName!.compareTo(D2.locName!);

  static int ascendingSortforhospitalsearchdists(
          GetDistrictsForHospitals D1, GetDistrictsForHospitals D2) =>
      D1.locName!.compareTo(D2.locName!);

  // ignore: non_constant_identifier_names
  static int ascendingSortforhospitalsearchmandals(
          MandalMasterList D1, MandalMasterList D2) =>
      D1.mandalName!.compareTo(D2.mandalName!);
}
