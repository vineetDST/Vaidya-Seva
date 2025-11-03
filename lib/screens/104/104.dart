import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/testing/switch.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:ysraarogyasri_app/utils/constants.dart';

class OneZeroFourScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _OneZeroFourScreenState createState() => _OneZeroFourScreenState();
}

class _OneZeroFourScreenState extends State<OneZeroFourScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  bool isSwitchOn = false;
  bool status5 = false;
  bool status6 = false;
  String? sellanvalue;
  Locale? locale;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(delegate!.Helpline),
        // Text("Help Line"),
        centerTitle: true,
        // leading: Icon(Icons.menu),
        // backgroundColor: Colors.redAccent,
        actions: <Widget>[
          /* FlutterSwitch(
              width: 100.0,
              height: 55.0,
              toggleSize: 45.0,
              value: status5,
              borderRadius: 30.0,
              padding: 2.0,
              showOnOff: true,
              activeToggleColor:  Color.fromRGBO(63, 51, 255, 1.0),
              inactiveToggleColor: Colors.blue,
              activeSwitchBorder: Border.all(
                color: Color(0xFF00D2B8),
                width: 6.0,
              ),
              inactiveSwitchBorder: Border.all(
                color: Color(0xFF29B6F6),
                width: 6.0,
              ),
              activeColor: Color(0xFF55DDCA),
              inactiveColor: Color(0xFF54C5F8),
              activeIcon:
              Image.asset(
                'assets/android-ENGLISH1080.png',
                width: SizeConfig.blockSizeHorizontal * 315,
                height: SizeConfig.blockSizeVertical* 195,
              ),
              inactiveIcon:
              Image.asset(
                'assets/android-chrome-1024.png',
                width: SizeConfig.blockSizeHorizontal * 315,
                height: SizeConfig.blockSizeVertical* 195,
              ),

              onToggle: (val) {
                setState(() {
                  status5 = val;

                  performsavepreferences(val);
                  if(val)
                    {
                      S.load(Locale("en", ""));
                      // locale = S.delegate!.supportedLocales[0];
                      // Fluttertoast.showToast(msg: "English Language", toastLength: Toast.LENGTH_SHORT);
                    }
                  else  {
                    S.load(Locale("te", ""));
                    // locale = S.delegate!.supportedLocales[1];
                    // Fluttertoast.showToast(msg: "Telugu Language", toastLength: Toast.LENGTH_SHORT);
                  }

                });
              },
            ),*/

          IconButton(icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
        ],

        /*  actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.logout,
                ),
                onPressed: () async {
                  prefs = await SharedPreferences.getInstance();
                  prefs.setString('check_loggedin', "NO");
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) => LoginScreen(),
                    ),
                        (Route route) => false,
                  );
                }),
          ]*/
      ),
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              child: GestureDetector(
                onTap: () {
                  launch(("tel:  " + "104"));
                },
                child: Container(
                  margin: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.040,
                      right: MediaQuery.of(context).size.height * 0.040,
                      top: MediaQuery.of(context).size.height * 0.080,
                      bottom: MediaQuery.of(context).size.height * 0.050),
                  color: Colors.white,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: new Image.asset(
                      'assets/104Screennew.jpg',
                      // fit: BoxFit.fill
                    ),
                  ),
                ),
              ),
            ),

            /*Expanded(
              child: Container(
                  color: Colors.white,
                  child: new Image.asset(
                    'assets/104.jpg',
                    width: SizeConfig.blockSizeHorizontal * 115,
                  )),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.120),
            Container(
              child: Text("PRESS HERE TO MAKE A CALL",
                style: TextStyle(
                    color: Colors.black54,
                    fontSize: MediaQuery.of(context)
                        .size
                        .height *
                        0.022),
                // overflow: TextOverflow.ellipsis
              ),
            ),

            SizedBox(height: MediaQuery.of(context).size.height * 0.030),

            Container(
              child: GestureDetector(
                onTap: () {
                  launch(("tel:  " + "104"));
                },
                child: Container(
                  color: Colors.white,
                  child: SvgPicture.asset(
                    'assets/telephone1.svg',
                    width: SizeConfig.blockSizeHorizontal * 25,
                  ),
                ),
              ),
            ),




            SizedBox(height: MediaQuery.of(context).size.height * 0.040),*/
          ],
        ),
      ),
      bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black,
                blurRadius: 3,
              ),
            ],
          ),
          child: BottomNavigationBar(
            //backgroundColor: Colors.blue,
            unselectedItemColor: Colors.black,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/homebottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Home,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/hospitalbottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Hospitals,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/nearbybottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Nearby,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/contactbottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.ContactUs,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/104bottom.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: '104',
              ),
            ],
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.black,
            selectedFontSize: 12,
            onTap: _onItemTapped,
          )),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Main"),
          ),
          (Route route) => false,
        );
      } else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("Hospitals"),
          ),
          (Route route) => false,
        );
      } else if (selected == 2) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("NearBy"),
          ),
          (Route route) => false,
        );
      } else if (selected == 3) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("ContactUs"),
          ),
          (Route route) => false,
        );
      } else if (selected == 4) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("104"),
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
