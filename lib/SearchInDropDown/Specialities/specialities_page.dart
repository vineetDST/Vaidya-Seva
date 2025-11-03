import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/search_widget.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Global/utils.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Specialities/speciality_listtile_widget.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';
import 'package:ysraarogyasri_app/models/getspecialitiesmain.dart';

class SpecialityPage extends StatefulWidget {
  List<GetSpecialities> specialitieslistmain = [];

  SpecialityPage(this.specialitieslistmain, {Key? key}) : super(key: key);

  @override
  _SpecialityPage createState() => _SpecialityPage();
}

class _SpecialityPage extends State<SpecialityPage> {
  String text = '';
  List<GetSpecialities> selectedSpecialities = [];

  @override
  void initState() {
    // selectedSpecialities = widget.specialitieslistmain;
    super.initState();
  }

  bool containsSearchTextforspecialities(GetSpecialities specialities) {
    final name =
        specialities.disMainName == null ? "" : specialities.disMainName;
    final textLower = text.toLowerCase();
    final specialityLower = name!.toLowerCase();
    return specialityLower.contains(textLower);
    // return name.contains(text);
  }

  List<GetSpecialities> getPrioritizedSpecialities(
      List<GetSpecialities> specialitieslist) {
    final notSelectedSpecialities = List.of(specialitieslist)
      ..removeWhere(
          (specialities) => selectedSpecialities.contains(specialities));

    return [
      ...List.of(selectedSpecialities)
        ..sort(Utils.ascendingSortforspecialities),
      ...notSelectedSpecialities,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    final specialitiesprovider = Provider.of<GetSpecialitiesMain>(context);

    // final allspecialities = getPrioritizedSpecialities( widget.specialitieslistmain);
    final allspecialities = widget.specialitieslistmain;

    final getspecialities =
        allspecialities.where(containsSearchTextforspecialities).toList();
    // final getspecialities = widget.specialitieslistmain ;

    return Scaffold(
      appBar: buildAppBar(
          delegate!.OnlySpecialities, delegate!.OnlySpecialitiesselect),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              children: getspecialities.map((specialities) {
                final isSelected = selectedSpecialities.contains(specialities);

                return SpecialityListTileWidget(
                  speciality: specialities,
                  isSelected: isSelected,
                  onSelectedSpeciality: selectSpeciality,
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
      title: Text(paramone),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: SearchWidget(
          text: text,
          onChanged: (text) => setState(() => this.text = text),
          hintText: paramtwo,
        ),
      ),
    );
  }

  void selectSpeciality(GetSpecialities spec) {
    Navigator.pop(context, spec);
  }
}
