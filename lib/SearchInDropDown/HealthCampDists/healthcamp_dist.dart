import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/search_widget.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/utils.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/HealthCampDists/healthcampdist_listtile.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';

class HealthCampDistPage extends StatefulWidget {
  List<GetDistrictsForHealthCamp> districtslistmain = [];

  HealthCampDistPage(this.districtslistmain, {Key? key}) : super(key: key);

  @override
  _HealthCampDistPage createState() => _HealthCampDistPage();
}

class _HealthCampDistPage extends State<HealthCampDistPage> {
  String text = '';
  List<GetDistrictsForHealthCamp> selectedDistricts = [];

  @override
  void initState() {
    // selectedDistricts = widget.districtslistmain;
    super.initState();
  }

  bool containsSearchTextforspecialities(GetDistrictsForHealthCamp districts) {
    final name = districts.locName == null ? "" : districts.locName;
    final textLower = text.toLowerCase();
    final specialityLower = name!.toLowerCase();
    return specialityLower.contains(textLower);
    // return name.contains(text);
  }

  List<GetDistrictsForHealthCamp> getPrioritizedSpecialities(
      List<GetDistrictsForHealthCamp> specialitieslist) {
    final notSelectedSpecialities = List.of(specialitieslist)
      ..removeWhere((districts) => selectedDistricts.contains(districts));

    return [
      ...List.of(selectedDistricts)
        ..sort(Utils.ascendingSortforhealthcampdists),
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

                return HealthCampDistListTileWidget(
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

  void selectDistrict(GetDistrictsForHealthCamp dist) {
    Navigator.pop(context, dist);
  }
}
