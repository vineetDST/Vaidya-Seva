import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';

import '../../models/GetMandalListMain.dart';

class HospitalSearchMandalListTileWidget extends StatelessWidget {
  final MandalMasterList mandal;
  final bool isSelected;
  final ValueChanged<MandalMasterList> onSelectedMandal;

  const HospitalSearchMandalListTileWidget({
    Key? key,
    required this.mandal,
    required this.isSelected,
    required this.onSelectedMandal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedColor = Theme.of(context).primaryColor;
    final style = isSelected
        ? TextStyle(
            fontSize: 18,
            color: selectedColor,
            fontWeight: FontWeight.bold,
          )
        : TextStyle(fontSize: 18);

    return ListTile(
      onTap: () => onSelectedMandal(mandal),
      title: Text(
        mandal.mandalName!,
        style: style,
      ),
      /* trailing:
      isSelected ? Icon(Icons.check, color: selectedColor, size: 26) : null,*/
    );
  }
}
