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

import '../../models/GetMandalListMain.dart';
import 'hospitalsearchmandal_listtile.dart';

class HospitalSearchMandalPage extends StatefulWidget {
  List<MandalMasterList> mandallistmain = [];

  HospitalSearchMandalPage(this.mandallistmain, {Key? key}) : super(key: key);

  @override
  _HospitalSearchMandalPage createState() => _HospitalSearchMandalPage();
}

class _HospitalSearchMandalPage extends State<HospitalSearchMandalPage> {
  String text = '';
  List<MandalMasterList> selectedMandals = [];

  @override
  void initState() {
    // selectedDistricts = widget.mandallistmain;
    super.initState();
  }

  bool containsSearchTextforspecialities(MandalMasterList mandals) {
    final name = mandals.mandalName == null ? "" : mandals.mandalName;
    final textLower = text.toLowerCase();
    final specialityLower = name!.toLowerCase();
    return specialityLower.contains(textLower);
    // return name.contains(text);
  }

  List<MandalMasterList> getPrioritizedSpecialities(
      List<MandalMasterList> specialitieslist) {
    final notSelectedSpecialities = List.of(specialitieslist)
      ..removeWhere((mandals) => selectedMandals.contains(mandals));

    return [
      ...List.of(selectedMandals)
        ..sort(Utils.ascendingSortforhospitalsearchmandals),
      ...notSelectedSpecialities,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    // final allspecialities = getPrioritizedSpecialities( widget.mandallistmain);
    final allspecialities = widget.mandallistmain;

    final getspecialities =
        allspecialities.where(containsSearchTextforspecialities).toList();
    // final getspecialities = widget.mandallistmain ;

    return Scaffold(
      appBar: buildAppBar(delegate!.SelectMandal, delegate!.SelectMandaltag),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              children: getspecialities.map((mandals) {
                final isSelected = selectedMandals.contains(mandals);

                return HospitalSearchMandalListTileWidget(
                  mandal: mandals,
                  isSelected: isSelected,
                  onSelectedMandal: selectmondal,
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

  void selectmondal(MandalMasterList mondal) {
    Navigator.pop(context, mondal);
  }
}
