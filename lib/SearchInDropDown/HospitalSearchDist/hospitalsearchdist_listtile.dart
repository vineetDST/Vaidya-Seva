import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';

class HospitalSearchDistListTileWidget extends StatelessWidget {
  final GetDistrictsForHospitals district;
  final bool isSelected;
  final ValueChanged<GetDistrictsForHospitals> onSelectedDistrict;

  const HospitalSearchDistListTileWidget({
    Key? key,
    required this.district,
    required this.isSelected,
    required this.onSelectedDistrict,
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
      onTap: () => onSelectedDistrict(district),
      title: Text(
        district.locName!,
        style: style,
      ),
      /* trailing:
      isSelected ? Icon(Icons.check, color: selectedColor, size: 26) : null,*/
    );
  }
}
