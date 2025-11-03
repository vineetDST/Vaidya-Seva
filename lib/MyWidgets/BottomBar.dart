import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';

class BottomMenu extends StatefulWidget {

  int selectedIndex = 0;
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<BottomMenu> {

  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {

    return BottomNavigationBar(
      items:[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Movies',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.new_releases),
          label: 'Releases',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.question_answer),
          label: 'Curiosities',
        )
      ],
      currentIndex: _selectedIndex, // the variable is undefined
      onTap: _onItemTapped, // the function is undefined
      selectedItemColor: Colors.red[800],
      backgroundColor: Colors.black,
      unselectedItemColor: Colors.white,
    );
  }




  void _onItemTapped(int index) {

    setState(() {
      int selected = index;

      if (selected == 0) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("GuestHospitals"),
          ),
              (Route route) => false,
        );
      }
      else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Guest104"),
          ),
              (Route route) => false,
        );
      }
      else if (selected == 2) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("GuestNearBy"),
          ),
              (Route route) => false,
        );
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      // Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      print(selected);
    });
  }
}