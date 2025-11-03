import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';

class SpecialityListTileWidget extends StatelessWidget {
  final GetSpecialities speciality;
  final bool isSelected;
  final ValueChanged<GetSpecialities> onSelectedSpeciality;

  const SpecialityListTileWidget({
    Key? key,
    required this.speciality,
    required this.isSelected,
    required this.onSelectedSpeciality,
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
      onTap: () => onSelectedSpeciality(speciality),
      title: Text(
        speciality.disMainName!,
        style: style,
      ),
      /* trailing:
      isSelected ? Icon(Icons.check, color: selectedColor, size: 26) : null,*/
    );
  }
}
