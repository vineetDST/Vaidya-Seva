import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/search_widget.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/utils.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/HealthCampDists/healthcampdist_listtile.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/HospitalSearchDist/hospitalsearchdist_listtile.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';

class HospitalSearchDistPage extends StatefulWidget {
  List<GetDistrictsForHospitals> districtslistmain;

  HospitalSearchDistPage(this.districtslistmain, {Key? key}) : super(key: key);

  @override
  _HospitalSearchDistPage createState() => _HospitalSearchDistPage();
}

class _HospitalSearchDistPage extends State<HospitalSearchDistPage> {
  String text = '';
  List<GetDistrictsForHospitals> selectedDistricts = [];

  @override
  void initState() {
    // selectedDistricts = widget.districtslistmain;
    super.initState();
  }

  bool containsSearchTextforspecialities(GetDistrictsForHospitals districts) {
    final name = districts.locName == null ? "" : districts.locName;
    final textLower = text.toLowerCase();
    final specialityLower = name!.toLowerCase();
    return specialityLower.contains(textLower);
    // return name.contains(text);
  }

  List<GetDistrictsForHospitals> getPrioritizedSpecialities(
      List<GetDistrictsForHospitals> specialitieslist) {
    final notSelectedSpecialities = List.of(specialitieslist)
      ..removeWhere((districts) => selectedDistricts.contains(districts));

    return [
      ...List.of(selectedDistricts)
        ..sort(Utils.ascendingSortforhospitalsearchdists),
      ...notSelectedSpecialities,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    // final allspecialities = getPrioritizedSpecialities( widget.districtslistmain);
    final allspecialities = widget.districtslistmain;

    final getspecialities =
        allspecialities.where(containsSearchTextforspecialities).toList();
    // final getspecialities = widget.districtslistmain ;

    return Scaffold(
      appBar:
          buildAppBar(delegate!.SelectDistrict, delegate!.SelectDistricttag),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              children: getspecialities.map((districts) {
                final isSelected = selectedDistricts.contains(districts);

                return HospitalSearchDistListTileWidget(
                  district: districts,
                  isSelected: isSelected,
                  onSelectedDistrict: selectDistrict,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget buildAppBar(paramone, paramtwo) {
    return AppBar(
      title: Text(paramtwo),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: SearchWidget(
          text: text,
          onChanged: (text) => setState(() => this.text = text),
          hintText: paramone,
        ),
      ),
    );
  }

  void selectDistrict(GetDistrictsForHospitals dist) {
    Navigator.pop(context, dist);
  }
}
