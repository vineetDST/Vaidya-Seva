import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/guest_home_gridview_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/Home/GuestHomeGridWidget.dart';
import 'package:ysraarogyasri_app/testing/switch.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:ysraarogyasri_app/utils/constants.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';
// import 'package:package_info/package_info.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ysraarogyasri_app/utils/version_alert.dart';
import 'package:ysraarogyasri_app/widgets/InternetAlert.dart';

class GuestHomeScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _GuestHomeScreenState createState() => _GuestHomeScreenState();
}

class _GuestHomeScreenState extends State<GuestHomeScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  bool isSwitchOn = false;
  bool status5 = false;
  bool status6 = false;
  String? sellanvalue;
  Locale? locale;
  String? localelanselected;

  late PackageInfo packageInfo;
  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;
  String? appversionvalue;
  StreamSubscription? internetconnection;
  bool isoffline = false;

  VersionAlert versionalert = new VersionAlert();
  String progilephoto =
      'https://upload.wikimedia.org/wikipedia/commons/8/89/Portrait_Placeholder.png';
  GuestHomeGridViewBeanList _guestHomeGridViewBeanList =
      new GuestHomeGridViewBeanList();

  @override
  void initState() {
    checkConnection();
    getversionnum();
    getSharedPrefs();

    super.initState();
  }

  void checkConnection() async {
    // internetconnection = Connectivity()
    //     .onConnectivityChanged
    //     .listen((ConnectivityResult result) {
    //   // whenevery connection status is changed.
    //   if (result == ConnectivityResult.none) {
    //     //there is no any connection
    //     setState(() {
    //       isoffline = true;
    //     });
    //   } else if (result == ConnectivityResult.mobile) {
    //     //connection is mobile data network
    //     setState(() {
    //       isoffline = false;
    //     });
    //   } else if (result == ConnectivityResult.wifi) {
    //     //connection is from wifi
    //     setState(() {
    //       isoffline = false;
    //     });
    //   }
    // }); // using this l

    internetconnection = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      if (result.contains(ConnectivityResult.none)) {
        setState(() {
          isoffline = true;
        });
      } else {
        setState(() {
          isoffline = false;
        });
      }
    });
  }

  void getversionnum() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appversionvalue = await UserSecureStorage.getAppVersionval() ?? '0.0.0';
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    buildNumber = packageInfo.buildNumber;
    version = packageInfo.version;

    String localvalsubstr = version!.substring(2, version?.length);
    /* double localval = double.parse(localvalsubstr);
    double storeval = double.parse(appversionvalue);*/

    int servicesendnewval =
        getExtendedVersionNumber(appversionvalue!); // return 10020003
    int storeoldvalue = getExtendedVersionNumber(version!);

    if (servicesendnewval > storeoldvalue) {
      versionalert.showversionalert(context, "Please update the App");
    }
  }

  int getExtendedVersionNumber(String version) {
    List versionCells = version.split('.');
    versionCells = versionCells.map((i) => int.parse(i)).toList();
    return versionCells[0] * 100000 + versionCells[1] * 1000 + versionCells[2];
  }

  Future<Null> getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final preflanguageselectedvalue =
        await UserSecureStorage.getLanguageSelected() ?? 'tel';
    setState(() {
      // sellanvalue = prefs.getString('selected_locale') ?? 'tel' ;
      sellanvalue = preflanguageselectedvalue;

      if (sellanvalue != "en") {
        status5 = false;
        Constants.HomeLabelName = "హోమ్";
        Constants.HospitalLabelName = "ఆసుపత్రుల వివరాలు";
        Constants.NearByLabelName = "సమీపంలో";
        Constants.HealthCampsLabelName = "ఉచిత వైద్య శిబిరం";
        Constants.SchemeCoverageLabelName = "పథకం ప్రయోజనాలు";
        Constants.FAQsLabelName = "తరచుగా అడిగే ప్రశ్నలు";
        Constants.ContactusLabelName = "సంప్రదించండి";
        Constants.BoardoftrusteesLabelName = "ట్రస్టీల వివరాలు";
        Constants.ProcedureSearchLabelName = "చికిత్సల వివరాలు";
      } else if (sellanvalue == "en") {
        status5 = true;
        Constants.HomeLabelName = "Home";
        Constants.HospitalLabelName = "Hospitals Search";
        Constants.NearByLabelName = "Near By";
        Constants.HealthCampsLabelName = "Health Camps";
        Constants.SchemeCoverageLabelName = "Scheme Coverage";
        Constants.FAQsLabelName = "FAQ's";
        Constants.ContactusLabelName = "Contact Us";
        Constants.BoardoftrusteesLabelName = "Board of Trustees";
        Constants.ProcedureSearchLabelName = "Treatment Search";
      }
      print(sellanvalue);
    });
  }

  Future<Null> performsavepreferences(bool val) async {
    String booleanstrvalue = (val) ? "true" : "false";

    if (booleanstrvalue == "true") {
      await UserSecureStorage.setLanguageSelected("en");
    } else {
      await UserSecureStorage.setLanguageSelected("tel");
    }

    setState(() {
      if (booleanstrvalue == "true") {
        S.load(Locale("en", ""));
        // prefs.setString('selected_locale', "en");
        // await UserSecureStorage.setIfLogged("en");
        // locale = S.delegate!.supportedLocales[0];
        Constants.HomeLabelName = "Home";
        Constants.HospitalLabelName = "Hospitals Search";
        Constants.NearByLabelName = "Near By";
        Constants.HealthCampsLabelName = "Health Camps";
        Constants.SchemeCoverageLabelName = "Scheme Coverage";
        Constants.FAQsLabelName = "FAQ's";
        Constants.ContactusLabelName = "Contact Us";
        Constants.BoardoftrusteesLabelName = "Board of Trustees";
        Constants.ProcedureSearchLabelName = "Treatment Search";

        // Fluttertoast.showToast(msg: "English Language", toastLength: Toast.LENGTH_SHORT);
      } else {
        S.load(Locale("te", ""));
        // prefs.setString('selected_locale', "tel");
        // await UserSecureStorage.setIfLogged("tel");
        // locale = S.delegate!.supportedLocales[1];
        Constants.HomeLabelName = "హోమ్";
        Constants.HospitalLabelName = "ఆసుపత్రుల వివరాలు";
        Constants.NearByLabelName = "సమీపంలో";
        Constants.HealthCampsLabelName = "ఉచిత వైద్య శిబిరం";
        Constants.SchemeCoverageLabelName = "పథకం ప్రయోజనాలు";
        Constants.FAQsLabelName = "తరచుగా అడిగే ప్రశ్నలు";
        Constants.ContactusLabelName = "సంప్రదించండి";
        Constants.BoardoftrusteesLabelName = "ట్రస్టీల వివరాలు";
        Constants.ProcedureSearchLabelName = "చికిత్సల వివరాలు";
        // Fluttertoast.showToast(msg: "Telugu Language", toastLength: Toast.LENGTH_SHORT);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    localelanselected = Intl.getCurrentLocale();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Color(0xFFE1F1FF),
      appBar: AppBar(
          shadowColor: Color(0xFF2169B2),

          // iconTheme: IconThemeData(color: Colors.blue),

          // title: Text(delegate!.GuestHome),
          // Text("DR YSRAHCT"),
          centerTitle: true,
          title: Image.asset(
            'assets/ysr.png',
            height: MediaQuery.of(context).size.height * 0.070,
            width: MediaQuery.of(context).size.height * 0.070,
            // fit: BoxFit.cover
          ),

          /*    leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: const Icon(
                  Icons.menu,
                  color: Colors.red,
                  size: 44, // Changing Drawer Icon Size
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              );
            },
          ),*/

          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFE1F1FF),
                ])),
          ),

          // backgroundColor: const Color(0xFFE1F1FF),

          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            FlutterSwitch(
              width: MediaQuery.of(context).size.height * 0.115,
              height: MediaQuery.of(context).size.height * 0.060,
              toggleSize: 45.0,
              value: status5,
              borderRadius: 30.0,
              padding: 2.0,
              showOnOff: true,
              activeToggleColor: Color.fromRGBO(63, 51, 255, 1.0),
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
              activeIcon: Image.asset(
                'assets/android-ENGLISH1080.png',
                width: SizeConfig.blockSizeHorizontal * 315,
                height: SizeConfig.blockSizeVertical * 195,
              ),
              inactiveIcon: Image.asset(
                'assets/android-chrome-1024.png',
                width: SizeConfig.blockSizeHorizontal * 315,
                height: SizeConfig.blockSizeVertical * 195,
              ),
              onToggle: (val) {
                setState(() {
                  status5 = val;

                  performsavepreferences(val);
                  if (val) {
                    S.load(Locale("en", ""));
                    // locale = S.delegate!.supportedLocales[0];
                    // Fluttertoast.showToast(msg: "English Language", toastLength: Toast.LENGTH_SHORT);
                  } else {
                    S.load(Locale("te", ""));
                    // locale = S.delegate!.supportedLocales[1];
                    // Fluttertoast.showToast(msg: "Telugu Language", toastLength: Toast.LENGTH_SHORT);
                  }
                });
              },
            ),

            /*  IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),*/
          ]),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.0,
            vertical: MediaQuery.of(context).size.height * 0.0),
        child: Wrap(
          children: <Widget>[
            Container(
              child: InterntAAlert.errmsg(
                  "No Internet Connection Available", isoffline),
              //to show internet connection message on isoffline = true.
            ),
            Container(
              height: SizeConfig.blockSizeVertical * 22,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/slider.png"),
                      fit: BoxFit.cover)),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.020,
                  right: MediaQuery.of(context).size.height * 0.003,
                  bottom: MediaQuery.of(context).size.height * 0.003,
                  top: MediaQuery.of(context).size.height * 0.030),
              child: Text(
                "Welcome Guest",
                style: TextStyle(
                  color: Color(0xFF2169B2),
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.height * 0.030,
                ),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.fade,
              ),
            ),
            GuestHomeGridWidget(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        //backgroundColor: Colors.blue,
        // unselectedItemColor: Colors.black,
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
                          image: AssetImage("assets/homebottombardark.png"),
                          fit: BoxFit.cover)),
                ),
                // Text(delegate!.Nearby)
              ],
            ),
            label: delegate!.Home,
          ),

          /* BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: Icon(Icons.home, size: 30.0, color: Colors.blue,
                  ),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),
            label: delegate!.Home,
          ),*/

          /* BottomNavigationBarItem(
           icon:
           //Icon(Icons.home, size: 40.0),
             Icon(FontAwesomeIcons.solidHospital),
            label: delegate!.Home,
          ),*/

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

          /* BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: Icon(FontAwesomeIcons.hospitalUser, size: 30.0, color: const Color(0xFFCFCFCF)
                  ),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),
            label: delegate!.Hospitals,
          ),*/

          /*BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: ImageIcon(AssetImage('assets/hospitals.png'),
                    color: const Color(0xFFCFCFCF),),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),


            label: delegate!.Hospitals,
          ),*/

          /*  BottomNavigationBarItem(

            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: ImageIcon(AssetImage('assets/camps.png'),
                    color: const Color(0xFFCFCFCF),),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),

            label: delegate!.Nearby,
          ),*/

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

          /*BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: Icon(Icons.medical_services_rounded, size: 30.0, color: const Color(0xFFCFCFCF)
                  ),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),
            label: delegate!.Nearby,
          ),*/

          /*  BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: Icon(Icons.call_rounded, size: 30.0, color: const Color(0xFFCFCFCF)
                  ),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),
            label: delegate!.ContactUs,
          ),*/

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

          /* BottomNavigationBarItem(
            icon: Column(
              children: [
                Container(
                  width:  MediaQuery.of(context).size.height * 0.040,
                  height:  MediaQuery.of(context).size.height * 0.040,
                  child: Icon(FontAwesomeIcons.phone, size: 30.0, color: const Color(0xFFCFCFCF)
                  ),
                ),
                // Text(delegate!.Hospitals)
              ],
            ),
            label: delegate!.ContactUs,
          ),*/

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

          /* BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/104.svg", width: MediaQuery.of(context).size.height * 0.060),
            label: '104',
          ),*/
        ],
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        selectedFontSize: 12,
        onTap: _onItemTapped,
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
      } else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHospitals"),
          ),
          (Route route) => false,
        );
      } else if (selected == 2) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestNearBy"),
          ),
          (Route route) => false,
        );
      } else if (selected == 3) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestContactUs"),
          ),
          (Route route) => false,
        );
      } else if (selected == 4) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Guest104"),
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
