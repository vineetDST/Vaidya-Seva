import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/models/homescreen_response_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/view_investigations.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/testing/switch.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:package_info/package_info.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/utils/constants.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';
import 'package:ysraarogyasri_app/utils/version_alert.dart';

class HomeScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Make below line true and initiallyExpanded true for initial open od EL
  bool isExpand = false;
  bool isExpandIP = false;
  bool isExpandOP = false;
  final list = List.generate(4, (index) => Text("Item ${index + 1}"));
  int _selectedIndex = 0;
  String useridValue = "";
  final scaffoldKey = GlobalKey<ScaffoldState>();
  APIService apiService = new APIService();
  HomeScreenResponseMain? homeScreenResponse;
  List<RecentOPCase> recentOPCase = [];
  List<RecentIPCase> recentIPCase = [];
  List<CardDetails> cardDetails = [];

  CustomAlert customalert = new CustomAlert();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  ExceptionHandle excep = ExceptionHandle();
  CustomAlert customalertfortoken = new CustomAlert();
  String distrctval = "";
  String? ErrorMessage;
  String? userCardNum_Val;

  bool isSwitchOn = false;
  bool status5 = false;
  bool status6 = false;
  String? sellanvalue;
  Locale? locale;
  String? localeforfont;
  String? localelanselected;

  PackageInfo? packageInfo;
  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;
  String? appversionvalue;

  VersionAlert versionalert = new VersionAlert();

  final GlobalKey expansionTileKey = GlobalKey();
  Future<dynamic>? _homeScreenFuture;
  @override
  void initState() {
    /*  setState(() {
      isExpand = false;
    });*/

    getversionnum();
    getSharedPrefs();
    super.initState();

    // if (userCardNum_Val != null) {
    //   _homeScreenFuture = apiService.GetHomeScreenDetailsMain(userCardNum_Val!);
    // }
  }

  void getversionnum() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appversionvalue = await UserSecureStorage.getAppVersionval() ?? '0.0.0';
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    buildNumber = packageInfo.buildNumber;
    version = packageInfo.version;

    String localvalsubstr = version!.substring(2, version!.length);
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

  Future getSharedPrefs() async {
    final prefcardnumbervalue = await UserSecureStorage.getUserCardNumval() ?? '';
    final prefuseridvalue = await UserSecureStorage.getUsername() ?? '';
    final preflanguageselectedvalue = await UserSecureStorage.getLanguageSelected() ?? 'tel';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = prefuseridvalue;

      // userCardNum_Val = prefs.getString('userCardNum_Value') ?? '';
      userCardNum_Val = prefcardnumbervalue;
    });

    // SharedPreferences prefsforlan = await SharedPreferences.getInstance();
    setState(() {
      // sellanvalue = prefsforlan.getString('selected_locale') ?? 'tel' ;
      sellanvalue = preflanguageselectedvalue;

      if (sellanvalue != "en") {
        status5 = false;
        Constants.HomeLabelName = "హోమ్";
        Constants.FamilyHealthRecordsLabelName =
            "కుటుంబ సభ్యుల ఆరోగ్య రికార్డులు";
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
        Constants.FamilyHealthRecordsLabelName = "Family Health Records";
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
        // locale = S.delegate!.supportedLocales[0];
        Constants.HomeLabelName = "Home";
        Constants.FamilyHealthRecordsLabelName = "Family Health Records";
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
        // locale = S.delegate!.supportedLocales[1];
        Constants.HomeLabelName = "హోమ్";
        Constants.FamilyHealthRecordsLabelName =
            "కుటుంబ సభ్యుల ఆరోగ్య రికార్డులు";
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
    homeScreenResponse = new HomeScreenResponseMain();
    recentOPCase = <RecentOPCase>[];
    recentIPCase = <RecentIPCase>[];
    cardDetails = <CardDetails>[];

    final delegate = S.of(context);
    SizeConfig().init(context);
    localeforfont = Intl.getCurrentLocale();

    localelanselected = Intl.getCurrentLocale();

    setState(() {
      if (localelanselected != "en") {
        // locale = S.delegate!.supportedLocales[1];
        Constants.HomeLabelName = "హోమ్";
        Constants.FamilyHealthRecordsLabelName =
            "కుటుంబ సభ్యుల ఆరోగ్య రికార్డులు";
        Constants.HospitalLabelName = "ఆసుపత్రుల వివరాలు";
        Constants.NearByLabelName = "సమీపంలో";
        Constants.HealthCampsLabelName = "ఉచిత వైద్య శిబిరం";
        Constants.SchemeCoverageLabelName = "పథకం ప్రయోజనాలు";
        Constants.FAQsLabelName = "తరచుగా అడిగే ప్రశ్నలు";
        Constants.ContactusLabelName = "సంప్రదించండి";
        Constants.BoardoftrusteesLabelName = "ట్రస్టీల వివరాలు";
        // Fluttertoast.showToast(msg: "English Language", toastLength: Toast.LENGTH_SHORT);
      } else {
        // locale = S.delegate!.supportedLocales[0];
        Constants.HomeLabelName = "Home";
        Constants.FamilyHealthRecordsLabelName = "Family Health Records";
        Constants.HospitalLabelName = "Hospitals Search";
        Constants.NearByLabelName = "Near By";
        Constants.HealthCampsLabelName = "Health Camps";
        Constants.SchemeCoverageLabelName = "Scheme Coverage";
        Constants.FAQsLabelName = "FAQ's";
        Constants.ContactusLabelName = "Contact Us";
        Constants.BoardoftrusteesLabelName = "Board of Trustees";
        // Fluttertoast.showToast(msg: "Telugu Language", toastLength: Toast.LENGTH_SHORT);
      }
      print(sellanvalue);
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          bottomOpacity: 0.0,
          elevation: 0.0,
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              delegate!.Familydetails,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white,
                fontSize: localeforfont == "te"
                    ? MediaQuery.of(context).size.height * 0.020 // slightly smaller for Telugu
                    : MediaQuery.of(context).size.height * 0.026,
              ),

            ),

          ),
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            FlutterSwitch(
              width: MediaQuery.of(context).size.height * 0.095,
              height: MediaQuery.of(context).size.height * 0.052,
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
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]
          /*actions: <Widget>[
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
      body: Material(
          child: FutureBuilder<dynamic>(
        future: apiService.GetHomeScreenDetailsMain(userCardNum_Val ?? ''),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Return a loading indicator while the data is being fetched
            return const Center(child: CircularProgressIndicator());
          }

          // Check for any errors that may have occurred
          if (snapshot.hasError) {
            // Print the error to the console for debugging
            print('FutureBuilder Error: ${snapshot.error}');
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.hasData) {
            try {
              if (snapshot.data.isEmpty) {
                homeScreenResponse = snapshot.data;
                distrctval = homeScreenResponse!.district!;
                Constants.UserNameLabelName =
                    homeScreenResponse!.familyHeadName!;
                print(distrctval);
              }
            } catch (_) {
              homeScreenResponse = snapshot.data;
              if (homeScreenResponse?.ErrorMessage != null) {
                ErrorMessage = homeScreenResponse?.ErrorMessage;
                Fluttertoast.showToast(
                    msg: ErrorMessage ?? "null",
                    toastLength: Toast.LENGTH_LONG);
                return Container();
              } else if (homeScreenResponse?.error == "invalid_token") {
                customalertfortoken.showError(context);
                return Container();
              }
            }

            homeScreenResponse = snapshot.data;
            print(homeScreenResponse?.cardNumber);
            // distrctval = homeScreenResponse!.district!;
            //   Constants.UserNameLabelName = homeScreenResponse!.familyHeadName!;
            // cardDetails = homeScreenResponse!.cardDetails!;
            // recentIPCase = homeScreenResponse!.recentIPCase!;
            // recentOPCase = homeScreenResponse!.recentOPCase!;
            distrctval = homeScreenResponse?.district ?? "";
            Constants.UserNameLabelName = homeScreenResponse?.familyHeadName ?? "";
            cardDetails = homeScreenResponse?.cardDetails ?? [];
            recentIPCase = homeScreenResponse?.recentIPCase ?? [];
            recentOPCase = homeScreenResponse?.recentOPCase ?? [];
            // print("cardDetails: ${cardDetails.toString()}");
            // print("recentIPCase: ${recentIPCase.toString()}");
            // print("recentOPCase: ${recentOPCase.toString()}");
            // print("isExpand: $isExpand");

            return Container(
              color: Colors.blue,
              child: Container(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.00,
                  right: MediaQuery.of(context).size.height * 0.00,
                  bottom: MediaQuery.of(context).size.height * 0.00,
                  top: MediaQuery.of(context).size.height * 0.0,
                ),
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.00,
                  right: MediaQuery.of(context).size.height * 0.00,
                  bottom: MediaQuery.of(context).size.height * 0.00,
                  top: MediaQuery.of(context).size.height * 0.0,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(
                        MediaQuery.of(context).size.height * 0.018),
                    topLeft: Radius.circular(
                        MediaQuery.of(context).size.height * 0.018),
                  ),
                  color: Colors.white,
                ),
                child: ListView(
                  children: <Widget>[
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.020,
                          bottom: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.max,
                        children: <Widget>[
                          SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 95,
                              height: SizeConfig.blockSizeVertical * 6,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    vertical:
                                        MediaQuery.of(context).size.height *
                                            0.002,
                                    horizontal:
                                        MediaQuery.of(context).size.height *
                                            0.006,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.height *
                                          0.014,
                                    ),
                                  ),
                                  backgroundColor: Colors
                                      .white, // Optional: Set your button color
                                  foregroundColor:
                                      Colors.blue, // Optional: Text/Icon color
                                ),
                                // onPressed: () {},
                                onPressed: () {
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          NavigationHomeScreen(
                                              "FamilyHealthRecords"),
                                    ),
                                    (Route route) => false,
                                  );
                                },
                                // color: Colors.blue,
                                // textColor: Colors.white,
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 5,
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "UHID :  ",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              homeScreenResponse?.uhid != null
                                                  ? homeScreenResponse!.uhid!
                                                  : "NA",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ]),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.max,
                                          children: <Widget>[
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
//                          this.quantity = this.incrementQuantity(this.quantity);
                                                });
                                              },
                                              iconSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.030,
                                              icon: Icon(Icons
                                                  .arrow_forward_ios_rounded),
                                              color: Colors.white,
                                            )
                                          ]),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.010,
                          bottom: MediaQuery.of(context).size.height * 0.0),
                      child:

                          /*   Card(
                          color: Colors.blueGrey[50],
                          child:*/

                          Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Color(0xffECF6FF),
                          border: Border.all(
                            color: Color(0xFFB7E2FF),
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.00,
                            right: MediaQuery.of(context).size.height * 0.00,
                            bottom: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.020,
                                    right: MediaQuery.of(context).size.height *
                                        0.010,
                                    top: MediaQuery.of(context).size.height *
                                        0.015,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.height *
                                          0.005),
                                  color: Color(0xffECF6FF),
                                  border: Border.all(
                                    color: Colors.black26,
                                    width: MediaQuery.of(context).size.height *
                                        0.001,
                                  ),
                                ),
                                /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.00,
                                            right: 0,
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.0,
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.010),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Expanded(
                                                child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery
                                                                        .of(
                                                                            context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                            right: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                            bottom: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.010,
                                                            top: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00),
                                                        child: Text(
                                                          delegate!.Address,
                                                          // "ADDRESS",
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xff2169B2),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.025),
                                                        ),
                                                      ),
                                                      Container(
                                                          // alignment: Alignment.centerLeft,
                                                          // padding: EdgeInsets.only(bottom: 0),
                                                          child: Text(
                                                              homeScreenResponse
                                                                          ?.village !=
                                                                      null
                                                                  ? homeScreenResponse!
                                                                      .village!
                                                                  : "",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022))),
                                                      Container(
                                                          // padding: EdgeInsets.only(bottom: 0),
                                                          child: Text(
                                                              homeScreenResponse!
                                                                          .mandal !=
                                                                      null
                                                                  ? homeScreenResponse!
                                                                      .mandal!
                                                                  : "",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black87,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022))),
                                                      Container(
                                                          // padding: EdgeInsets.only(bottom: 0),
                                                          child: Text(
                                                              homeScreenResponse?.district !=
                                                                      null
                                                                  ? homeScreenResponse!
                                                                      .district!
                                                                  : "",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black87,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022),
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis)),
                                                      Container(
                                                          // padding: EdgeInsets.only(bottom: 0),
                                                          child: Text(
                                                              homeScreenResponse!
                                                                          .state !=
                                                                      null
                                                                  ? homeScreenResponse!
                                                                      .state!
                                                                  : "",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black87,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022))),
                                                    ]),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ),
                            ]),
                      ),
                      // ),
                    ),

                    /* Container(
                        margin: EdgeInsets.all(
                            MediaQuery.of(context).size.height * 0.005),
                        child: Card(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[


                                Container(
                                  margin: EdgeInsets.all(
                                      MediaQuery.of(context).size.height * 0.010),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          stops: [0.5, 0.9],
                                          colors: [Colors.white, Colors.white])),
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.height *
                                            0.010,
                                        right: 0,
                                        top: MediaQuery.of(context).size.height *
                                            0.0,
                                        bottom: 0),
                                    height: SizeConfig.blockSizeVertical * 14,
                                    // flex: 3,
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                      children: <Widget>[
                                       Expanded(

                                          flex: 1,
                                          child: Container(
                                            // padding: const EdgeInsets.only(left: 10),
                                            // height: 150,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                              MainAxisAlignment.end,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  color: Colors.white,
                                                  width: SizeConfig.blockSizeHorizontal * 48,
                                                  height: SizeConfig.blockSizeVertical * 14,
                                                  child: homeScreenResponse
                                                      .photoFlag ==
                                                      "Y"
                                                      ? Image.memory(base64.decode(
                                                      homeScreenResponse
                                                          .familyPhoto))
                                                      : Image.asset(
                                                    'assets/family-photo.png',
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),




                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.025),
                                            // height: 150,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text(
                                                        delegate!.Address,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize:
                                                            MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow.ellipsis,
                                                      )),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          homeScreenResponse
                                                              .village !=
                                                              null
                                                              ? homeScreenResponse
                                                              .village
                                                              : "",
                                                          overflow:
                                                          TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                              color: Colors.black,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022))),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          homeScreenResponse
                                                              .mandal !=
                                                              null
                                                              ? homeScreenResponse
                                                              .mandal
                                                              : "",
                                                          overflow:
                                                          TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                              color: Colors.black87,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022))),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          homeScreenResponse
                                                              .district !=
                                                              null
                                                              ? homeScreenResponse
                                                              .district
                                                              : "",
                                                          style: TextStyle(
                                                              color: Colors.black87,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          overflow: TextOverflow
                                                              .ellipsis)),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          homeScreenResponse
                                                              .state !=
                                                              null
                                                              ? homeScreenResponse
                                                              .state
                                                              : "",
                                                          style: TextStyle(
                                                              color: Colors.black87,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022))),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ]),
                        ),
                      ),*/

                    cardDetails.length > 0
                        ? Container(
                            // color: Colors.red,
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.00,
                                right:
                                    MediaQuery.of(context).size.height * 0.00,
                                top: MediaQuery.of(context).size.height * 0.02,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.0),
                            child:
                                /* Card(
                          child: */
                                ListView.builder(
                              physics: ScrollPhysics(),
                              // physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) => Padding(
                                padding: (isExpand)
                                    ? EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      )
                                    : EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      ),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: (isExpand)
                                          ? Colors.white
                                          : Color(0xFFEFF7FF),
                                      borderRadius: (!isExpand)
                                          ? BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008))
                                          : BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008)),
                                      border: Border.all(
                                        color: Colors.blue,
                                      )),
                                  child: ExpansionTile(
                                    key: expansionTileKey,
                                    onExpansionChanged: (value) {
                                      // print("value: $value");
                                      setState(() {
                                        isExpand = !isExpand;
                                      });
                                    },
                                    title: Text(delegate!.Familydetails,
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.028,
                                            fontWeight: FontWeight.bold)),
                                    initiallyExpanded: isExpand,
                                    children: homeScreenResponse!.cardDetails!
                                        .map(
                                          (value) => Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.all(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.00),
                                                  height: SizeConfig
                                                          .blockSizeVertical *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.005),
                                                    color: Colors.white,
                                                    border: Border.all(
                                                      color: Colors.black26,
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.001,
                                                    ),
                                                  ),
                                                  margin: EdgeInsets.all(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.003),
                                                  child: Card(
                                                    elevation: 2,
                                                    margin: EdgeInsets.fromLTRB(
                                                        0.0, 0.0, 0.0, 0.0),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5.0),
                                                    ),
                                                    child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: <Widget>[
                                                          Container(
                                                            height: SizeConfig
                                                                    .blockSizeVertical *
                                                                14,
                                                            margin: EdgeInsets.all(
                                                                MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.002),
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(
                                                                    MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.012),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment
                                                                        .centerLeft,
                                                                    end: Alignment.centerRight,
                                                                    stops: [
                                                                      0.5,
                                                                      0.9
                                                                    ],
                                                                    colors: [
                                                                      Colors
                                                                          .white,
                                                                      Colors
                                                                          .white
                                                                    ])),
                                                            child: Container(
                                                              padding: EdgeInsets.only(
                                                                  left: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002,
                                                                  right: 0,
                                                                  top: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.0,
                                                                  bottom: 0),
                                                              // height: SizeConfig.blockSizeVertical * 17,
                                                              // flex: 3,
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                children: <Widget>[
                                                                  /* Expanded(

                                                          flex: 1,
                                                          child: Container(
                                                            // padding: const EdgeInsets.only(left: 10),
                                                            // height: 150,
                                                            child: Column(
                                                              mainAxisSize:
                                                              MainAxisSize
                                                                  .min,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[


                                                                Container(
                                                                  color: Colors
                                                                      .white,
                                                                  width: SizeConfig
                                                                      .blockSizeHorizontal *
                                                                      30,
                                                                  height:
                                                                  SizeConfig.blockSizeVertical *
                                                                      12,
                                                                  child:


                                                                      value.photoFlag ==
                                                                      "Y"
                                                                      ? Image.memory(base64.decode(value
                                                                      .photo))
                                                                      : Image
                                                                      .asset(
                                                                    'assets/dark_placeholder.jpg',
                                                                    fit:
                                                                    BoxFit.cover,
                                                                  ),

                                                                ),

                                                              ],
                                                            ),
                                                          ),
                                                        ),*/

                                                                  Expanded(
                                                                    // flex: 4,
                                                                    child:
                                                                        Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.005),
                                                                      // height: 150,
                                                                      child:
                                                                          Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: <Widget>[
                                                                          /* Expanded(
                                                                  flex: 1,
                                                                  child: Container(
                                                                    // alignment: Alignment.centerLeft,
                                                                    // padding: EdgeInsets.only(top: 0),
                                                                      child: Text(
                                                                        delegate!.Name,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .blue[700],
                                                                            fontWeight: FontWeight.bold,
                                                                            fontSize:
                                                                            MediaQuery.of(context).size.height * 0.022),
                                                                        overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                      )),
                                                                ),
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: Container(
                                                                    // alignment: Alignment.centerLeft,
                                                                    // padding: EdgeInsets.only(bottom: 0),
                                                                      child: Text(value.name != null ? value.name : "NA", overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.black, fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                ),*/

                                                                          Expanded(
                                                                            flex:
                                                                                1,
                                                                            child:
                                                                                Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                              Text(
                                                                                delegate!.Name,
                                                                                style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                overflow: TextOverflow.ellipsis,
                                                                              ),
                                                                              Text(value.name != null ? value.name! : "NA", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                            ]),
                                                                          ),
                                                                          Expanded(
                                                                            flex:
                                                                                1,
                                                                            child:
                                                                                Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                              Text(
                                                                                delegate!.Relation,
                                                                                style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                overflow: TextOverflow.ellipsis,
                                                                              ),
                                                                              Text(value.relation != null ? value.relation! : "NA", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                            ]),
                                                                          ),
                                                                          Expanded(
                                                                            flex:
                                                                                1,
                                                                            child:
                                                                                Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                              Text(
                                                                                delegate!.Gender,
                                                                                style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                overflow: TextOverflow.ellipsis,
                                                                              ),
                                                                              Text(value.gender != null ? value.gender! : "NA", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                            ]),
                                                                          ),
                                                                          Expanded(
                                                                            flex:
                                                                                1,
                                                                            child:
                                                                                Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.spaceAround, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                              Expanded(
                                                                                child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                  Text(
                                                                                    delegate!.Age,
                                                                                    style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    overflow: TextOverflow.ellipsis,
                                                                                  ),
                                                                                  Text(value.age != null ? value.age! : "NA", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                                ]),
                                                                              ),
                                                                              Expanded(
                                                                                child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                  Text(
                                                                                    delegate!.Bloodgroup,
                                                                                    style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    overflow: TextOverflow.ellipsis,
                                                                                  ),
                                                                                  Text(value.bloodGroup != null ? value.bloodGroup! : "NA", style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                                ]),
                                                                              ),
                                                                            ]),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ]),
                                                  ),
                                                ),
                                              ]),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),

                              itemCount: 1,
                            ),
                            // ),
                          )
                        : Container(),
                    cardDetails.length > 0
                        ? Container()
                        : Container(
                            padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.010,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.010,
                            ),
                            child: SizedBox(
                                width: SizeConfig.blockSizeHorizontal * 95,
                                height: SizeConfig.blockSizeVertical * 6,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      vertical:
                                          MediaQuery.of(context).size.height *
                                              0.002,
                                      horizontal:
                                          MediaQuery.of(context).size.height *
                                              0.006,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.014,
                                      ),
                                    ),
                                    backgroundColor: Colors
                                        .white, // Optional: Set your button color
                                    foregroundColor:
                                        Colors.red, // Optional: Text/Icon color
                                  ),
                                  onPressed: () {},
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: <Widget>[
                                      Expanded(
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                "NO Family Details Found",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ]),
                                      ),
                                    ],
                                  ),
                                )),
                          ),
                    recentIPCase.length > 0
                        ? Container(
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.00,
                                right:
                                    MediaQuery.of(context).size.height * 0.00,
                                top: MediaQuery.of(context).size.height * 0.01,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.0),
                            child:
                                /*Card(
                          child: */
                                ListView.builder(
                              physics: ScrollPhysics(),
                              // physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) => Padding(
                                padding: (isExpand)
                                    ? EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      )
                                    : EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      ),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: (isExpand)
                                          ? Colors.white
                                          : Color(0xFFEFF7FF),
                                      borderRadius: (!isExpand)
                                          ? BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008))
                                          : BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008)),
                                      border: Border.all(
                                        color: Colors.blue,
                                      )),
                                  child: ExpansionTile(
                                    onExpansionChanged: (value) {
                                      setState(() {
                                        isExpandIP = !isExpandIP;
                                      });
                                    },

                                    /* trailing: (isExpandIP) ? Icon(Icons.remove, size: MediaQuery.of(context).size.height * 0.042,
                                      color: Color(0xFF2169B2)
                                  )
                                      : Icon(Icons.add, size: MediaQuery.of(context).size.height * 0.042,
                                      color: Color(0xFF445063)),*/

                                    /*trailing: (isExpandIP)
                              ? Icon(
                                  Icons.remove_circle_outline,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.pink,
                                )
                              : Icon(Icons.add_circle_outline,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.blue),
                          onExpansionChanged: (value) {
                            setState(() {
                              isExpandIP = value;
                            });
                          },*/
                                    title: Text(delegate!.RecentIPcase,
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.026,
                                            fontWeight: FontWeight.bold)),
                                    initiallyExpanded: isExpandIP,
                                    children: homeScreenResponse!.recentIPCase!
                                        .map(
                                          (value) => Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0),
                                                  width: double.infinity,
                                                  // height: SizeConfig.blockSizeVertical * 15,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.005),
                                                    color: Colors.white,
                                                    border: Border.all(
                                                      color: Colors.black26,
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.001,
                                                    ),
                                                  ),
                                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                                  child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .CaseNo,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                              .blue[
                                                                          700],
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                                Text(
                                                                    value.caseNo !=
                                                                            null
                                                                        ? value
                                                                            .caseNo!
                                                                        : "NA",
                                                                    style: TextStyle(
                                                                        color: Colors.blue[
                                                                            700],
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontSize:
                                                                            MediaQuery.of(context).size.height *
                                                                                0.022),
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                /*Text(
                                                          utilizationCaseDetails[index]
                                                              .patientName !=
                                                              null
                                                              ? "Patient Name : "+ utilizationCaseDetails[index].patientName
                                                              : "Patient Name : "+ "Not Found "  ,
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .blue[900],
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),*/

                                                                /* Text(
                                                        delegate!.PatientName,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .blue[900],
                                                            fontWeight:
                                                            FontWeight
                                                                .bold,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),*/

                                                                Expanded(
                                                                  child: Text(
                                                                      value.name !=
                                                                              null
                                                                          ? value
                                                                              .name!
                                                                          : "NA",
                                                                      maxLines:
                                                                          1,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black87,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontSize: MediaQuery.of(context).size.height *
                                                                              0.022),
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right:
                                                                  MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.00,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          width:
                                                              double.infinity,
                                                          // height: SizeConfig.blockSizeVertical * 15,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.005),
                                                            color: Color(
                                                                0xffFFEFEF),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xffFFC8C8),
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.001,
                                                            ),
                                                          ),

                                                          child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .Hospital,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            value.hospName != null
                                                                                ? value.hospName!
                                                                                : "NA",
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            maxLines:
                                                                                1,
                                                                            style:
                                                                                TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .CaseStatus,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            value.caseStatus != null
                                                                                ? value.caseStatus!
                                                                                : "NA",
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            maxLines:
                                                                                1,
                                                                            style:
                                                                                TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: localelanselected !=
                                                                          "en"
                                                                      ? Column(
                                                                          mainAxisSize: MainAxisSize
                                                                              .max,
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment: CrossAxisAlignment
                                                                              .start,
                                                                          children: <Widget>[
                                                                              Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.DOA,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                                Text(
                                                                                  value.regdate != null ? value.regdate! : "NA",
                                                                                  style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                              ]),
                                                                              Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.DOD,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                                Text(
                                                                                  value.dod != null ? value.dod! : "NA",
                                                                                  style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                              ]),
                                                                            ])
                                                                      : Row(
                                                                          mainAxisSize: MainAxisSize
                                                                              .max,
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                              Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.DOA,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                                Text(
                                                                                  value.regdate != null ? value.regdate! : "NA",
                                                                                  style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                              ]),
                                                                              Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.DOD,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                                Text(
                                                                                  value.dod != null ? value.dod! : "NA",
                                                                                  style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                ),
                                                                              ]),
                                                                            ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .Amount,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Text(
                                                                          value.amount != null
                                                                              ? value.amount!
                                                                              : "NA",
                                                                          style: TextStyle(
                                                                              color: Color(0xff445063),
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .FollowUpDate,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Text(
                                                                          value.followupdate != null
                                                                              ? value.followupdate!
                                                                              : "NA",
                                                                          style: TextStyle(
                                                                              color: Color(0xff445063),
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .FollowUpAmount,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Text(
                                                                          value.folupAmount != null
                                                                              ? value.folupAmount!
                                                                              : "NA",
                                                                          style: TextStyle(
                                                                              color: Color(0xff445063),
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),

                                                        // For Vitals

                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              left: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005),
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          width:
                                                              double.infinity,
                                                          // height: SizeConfig.blockSizeVertical * 15,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.005),
                                                            color: Color(
                                                                0xffEFF7FF),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xffB7E2FF),
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.001,
                                                            ),
                                                          ),

                                                          child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.005,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.005,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Container(
                                                                          padding: EdgeInsets.only(
                                                                              left: MediaQuery.of(context).size.height * 0.00,
                                                                              right: 0,
                                                                              top: MediaQuery.of(context).size.height * 0.0,
                                                                              bottom: MediaQuery.of(context).size.height * 0.010),
                                                                          child: Row(
                                                                              // mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Expanded(
                                                                                  child: localelanselected != "en"
                                                                                      ? Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: <Widget>[
                                                                                          Container(
                                                                                            padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.00, right: MediaQuery.of(context).size.height * 0.005, top: MediaQuery.of(context).size.height * 0.0, bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                            child: Text(
                                                                                              delegate!.Vitals,
                                                                                              style: TextStyle(
                                                                                                  // color: Colors.blue[600],
                                                                                                  color: Colors.black87,
                                                                                                  fontWeight: FontWeight.bold,
                                                                                                  fontSize: MediaQuery.of(context).size.height * 0.026),
                                                                                            ),
                                                                                          ),
                                                                                          GestureDetector(
                                                                                            onTap: () {
                                                                                              Navigator.push(
                                                                                                context,
                                                                                                MaterialPageRoute(builder: (context) => ViewInvestigationsScreen(caseid: value.caseId != null ? value.caseId : "")),
                                                                                              );
                                                                                            },
                                                                                            child: Container(
                                                                                              decoration: BoxDecoration(
                                                                                                borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.005),
                                                                                                color: Color(0xffFFEFEF),
                                                                                                border: Border.all(
                                                                                                  color: Color(0xffFFC8C8),
                                                                                                  width: MediaQuery.of(context).size.height * 0.001,
                                                                                                ),
                                                                                              ),
                                                                                              // color:Colors.green[100],
                                                                                              padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.015, right: MediaQuery.of(context).size.height * 0.015, top: MediaQuery.of(context).size.height * 0.005, bottom: MediaQuery.of(context).size.height * 0.005),

                                                                                              child: Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: <Widget>[
                                                                                                Column(
                                                                                                  children: <Widget>[
                                                                                                    Container(
                                                                                                      padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.005, right: MediaQuery.of(context).size.height * 0.005, top: MediaQuery.of(context).size.height * 0.002, bottom: MediaQuery.of(context).size.height * 0.002),
                                                                                                      child: Text(
                                                                                                        delegate!.ViewInvestigations,
                                                                                                        style: TextStyle(
                                                                                                          fontWeight: FontWeight.bold,
                                                                                                          color: Color(0xffCB0000),
                                                                                                          fontSize: MediaQuery.of(context).size.height * 0.024,
                                                                                                        ),
                                                                                                        overflow: TextOverflow.ellipsis,
                                                                                                        textAlign: TextAlign.left,
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                )
                                                                                              ]),
                                                                                            ),
                                                                                          ),
                                                                                        ])
                                                                                      : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: <Widget>[
                                                                                          Container(
                                                                                            padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.00, right: MediaQuery.of(context).size.height * 0.005, top: MediaQuery.of(context).size.height * 0.0, bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                            child: Text(
                                                                                              delegate!.Vitals,
                                                                                              style: TextStyle(
                                                                                                  // color: Colors.blue[600],
                                                                                                  color: Colors.black87,
                                                                                                  fontWeight: FontWeight.bold,
                                                                                                  fontSize: MediaQuery.of(context).size.height * 0.026),
                                                                                            ),
                                                                                          ),
                                                                                          GestureDetector(
                                                                                            onTap: () {
                                                                                              Navigator.push(
                                                                                                context,
                                                                                                MaterialPageRoute(builder: (context) => ViewInvestigationsScreen(caseid: value.caseId != null ? value.caseId : "")),
                                                                                              );
                                                                                            },
                                                                                            child: Container(
                                                                                              decoration: BoxDecoration(
                                                                                                borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.005),
                                                                                                color: Color(0xffFFEFEF),
                                                                                                border: Border.all(
                                                                                                  color: Color(0xffFFC8C8),
                                                                                                  width: MediaQuery.of(context).size.height * 0.001,
                                                                                                ),
                                                                                              ),
                                                                                              // color:Colors.green[100],
                                                                                              padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.015, right: MediaQuery.of(context).size.height * 0.015, top: MediaQuery.of(context).size.height * 0.005, bottom: MediaQuery.of(context).size.height * 0.005),

                                                                                              child: Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.center, children: <Widget>[
                                                                                                Column(
                                                                                                  children: <Widget>[
                                                                                                    Container(
                                                                                                      padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.005, right: MediaQuery.of(context).size.height * 0.005, top: MediaQuery.of(context).size.height * 0.002, bottom: MediaQuery.of(context).size.height * 0.002),
                                                                                                      child: Text(
                                                                                                        delegate!.ViewInvestigations,
                                                                                                        style: TextStyle(
                                                                                                          fontWeight: FontWeight.bold,
                                                                                                          color: Color(0xffCB0000),
                                                                                                          fontSize: MediaQuery.of(context).size.height * 0.024,
                                                                                                        ),
                                                                                                        overflow: TextOverflow.ellipsis,
                                                                                                        textAlign: TextAlign.left,
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                )
                                                                                              ]),
                                                                                            ),
                                                                                          ),
                                                                                        ]),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Respiratoryrate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.respRate != null ? value.respRate! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Pulserate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.pulse != null ? value.pulse! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPLeft,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bpl != null ? value.bpl! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPRight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bpr != null ? value.bpr! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.020), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Height,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.height != null ? value.height! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Weight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.weight != null ? value.weight! : "", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BMI,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bmi != null ? value.bmi! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Tempature,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.temp != null ? value.temp! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),

                                                        Visibility(
                                                          visible:
                                                              localeforfont ==
                                                                      "te"
                                                                  ? true
                                                                  : false,
                                                          child: Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.00,
                                                                right: 0,
                                                                top: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.0,
                                                                bottom: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.010),
                                                            child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: <Widget>[
                                                                  Expanded(
                                                                    child: Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize
                                                                                .max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: <Widget>[
                                                                          Text(
                                                                            delegate!.DOA,
                                                                            style:
                                                                                TextStyle(color: Colors.blue, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                          ),
                                                                          Text(
                                                                              value.regdate != null ? value.regdate! : "NA",
                                                                              style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              overflow: TextOverflow.ellipsis),
                                                                        ]),
                                                                  ),
                                                                ]),
                                                          ),
                                                        ),

                                                        Visibility(
                                                          visible:
                                                              localeforfont ==
                                                                      "te"
                                                                  ? true
                                                                  : false,
                                                          child: Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.00,
                                                                right: 0,
                                                                top: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.0,
                                                                bottom: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.010),
                                                            child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceAround,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: <Widget>[
                                                                  Expanded(
                                                                    child: Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize
                                                                                .max,
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .start,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: <Widget>[
                                                                          Text(
                                                                            delegate!.DOD,
                                                                            style:
                                                                                TextStyle(color: Colors.blue, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                          ),
                                                                          Text(
                                                                              value.dod != null ? value.dod! : "NA",
                                                                              style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              overflow: TextOverflow.ellipsis),
                                                                        ]),
                                                                  ),
                                                                ]),
                                                          ),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Complaints,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.complaints !=
                                                                          null
                                                                      ? value
                                                                          .complaints!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Diagnosis,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.diagnosis !=
                                                                          null
                                                                      ? value
                                                                          .diagnosis!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Surgery,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.surgery !=
                                                                          null
                                                                      ? value
                                                                          .surgery!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        /* Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.0,
                                                    bottom:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.015),
                                                child: Row(
                                                    mainAxisSize:
                                                    MainAxisSize.max,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.AasaraAmount,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery.of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          value.aasaraAmount !=
                                                              null
                                                              ? value
                                                              .aasaraAmount
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          */ /* overflow: TextOverflow
                                                              .ellipsis*/ /*
                                                        ),
                                                      ),
                                                    ]),
                                              ),*/

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .OperativeFindings,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.operativeFindings !=
                                                                          null
                                                                      ? value
                                                                          .operativeFindings!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .ipAdvice,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.advice !=
                                                                          null
                                                                      ? value
                                                                          .advice!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        /*   GestureDetector(
                                                onTap: () {

                                                 */ /* Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            ViewInvestigationsScreen(
                                                                caseid: value
                                                                    .caseId !=
                                                                    null
                                                                    ? value
                                                                    .caseId
                                                                    : "")),
                                                  );*/ /*


                                                },
                                                child: Container(
                                                  padding: EdgeInsets.only(
                                                      left: MediaQuery.of(
                                                          context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right: 0,
                                                      top: MediaQuery.of(
                                                          context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom: MediaQuery.of(
                                                          context)
                                                          .size
                                                          .height *
                                                          0.015),
                                                  child: Row(
                                                      mainAxisSize:
                                                      MainAxisSize.max,
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .start,
                                                      children: <Widget>[
                                                        Text(
                                                          "View Investigations",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .blue[900],
                                                              fontWeight:
                                                              FontWeight
                                                                  .bold,
                                                              fontSize: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.028),
                                                          overflow:
                                                          TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ]),
                                                ),
                                              ),*/

                                                        /*  Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010),
                                                  child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          "Followup Date : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Text(
                                                            value.followupDate !=
                                                                    null
                                                                ? value
                                                                    .followupDate
                                                                : "",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black87,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.022),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis),
                                                      ]),
                                                ),*/
                                                        /* Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010),
                                                  child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          "Followup Amount : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Text(
                                                            value.followupAmount !=
                                                                    null
                                                                ? value
                                                                    .followupAmount
                                                                : "",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black87,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.022),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis),
                                                      ]),
                                                ),*/
                                                      ]),
                                                ),
                                              ]),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),

                              itemCount: 1,
                            ),
                          )
                        : Container(),
                    recentIPCase.length > 0
                        ? Container()
                        : Container(
                            padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.010,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.010,
                            ),
                            child: SizedBox(
                                width: SizeConfig.blockSizeHorizontal * 95,
                                height: SizeConfig.blockSizeVertical * 6,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      vertical:
                                          MediaQuery.of(context).size.height *
                                              0.002,
                                      horizontal:
                                          MediaQuery.of(context).size.height *
                                              0.006,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.014,
                                      ),
                                    ),
                                    backgroundColor: Colors
                                        .white, // Optional: Set your button color
                                    foregroundColor: Colors
                                        .black54, // Optional: Text/Icon color
                                  ),
                                  onPressed: () {},
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: <Widget>[
                                      Expanded(
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                delegate!.NOIPCasesFound,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ]),
                                      ),
                                    ],
                                  ),
                                )),
                          ),
                    recentOPCase.length > 0
                        ? Container(
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.00,
                                right:
                                    MediaQuery.of(context).size.height * 0.00,
                                top: MediaQuery.of(context).size.height * 0.01,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.0),
                            child:
                                /*  Card(
                          child: */
                                ListView.builder(
                              physics: ScrollPhysics(),
                              // physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) => Padding(
                                padding: (isExpand)
                                    ? EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      )
                                    : EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.012,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                      ),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: (isExpand)
                                          ? Colors.white
                                          : Color(0xFFEFF7FF),
                                      borderRadius: (!isExpand)
                                          ? BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008))
                                          : BorderRadius.all(Radius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.008)),
                                      border: Border.all(
                                        color: Colors.blue,
                                      )),
                                  child: ExpansionTile(
                                    onExpansionChanged: (value) {
                                      setState(() {
                                        isExpandOP = !isExpandOP;
                                      });
                                    },

                                    /* trailing: (isExpandOP) ? Icon(Icons.remove, size: MediaQuery.of(context).size.height * 0.042,
                                      color: Color(0xFF2169B2)
                                  )
                                      : Icon(Icons.add, size: MediaQuery.of(context).size.height * 0.042,
                                      color: Color(0xFF445063)),*/

                                    /*  trailing: (isExpandOP)
                              ? Icon(
                                  Icons.remove_circle_outline,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.pink,
                                )
                              : Icon(Icons.add_circle_outline,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.blue),
                          onExpansionChanged: (value) {
                            setState(() {
                              isExpandOP = value;
                            });
                          },*/

                                    title: Text(delegate!.RecentOPcase,
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.026,
                                            fontWeight: FontWeight.bold)),
                                    initiallyExpanded: isExpandOP,
                                    children: homeScreenResponse!.recentOPCase!
                                        .map(
                                          (value) => Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0),
                                                  width: double.infinity,
                                                  // height: SizeConfig.blockSizeVertical * 15,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.005),
                                                    color: Colors.white,
                                                    border: Border.all(
                                                      color: Colors.black26,
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.001,
                                                    ),
                                                  ),
                                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                                  child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate!
                                                                      .OPID,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                                Text(
                                                                    value.opNumber !=
                                                                            null
                                                                        ? value
                                                                            .opNumber!
                                                                        : "NA",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontSize:
                                                                            MediaQuery.of(context).size.height *
                                                                                0.022),
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis),
                                                              ]),
                                                        ),

                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right:
                                                                  MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.00,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          width:
                                                              double.infinity,
                                                          // height: SizeConfig.blockSizeVertical * 15,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.005),
                                                            color: Color(
                                                                0xffFFEFEF),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xffFFC8C8),
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.001,
                                                            ),
                                                          ),

                                                          child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .Hospital,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            value.hospName != null
                                                                                ? value.hospName!
                                                                                : "NA",
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            maxLines:
                                                                                1,
                                                                            style: TextStyle(
                                                                                color: Color(0xff445063),
                                                                                // overflow: TextOverflow.ellipsis,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Text(
                                                                          delegate
                                                                              .CaseStatus,
                                                                          style: TextStyle(
                                                                              color: Colors.black54,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            value.caseStatus != null
                                                                                ? value.caseStatus!
                                                                                : "NA",
                                                                            overflow:
                                                                                TextOverflow.ellipsis,
                                                                            maxLines:
                                                                                1,
                                                                            style:
                                                                                TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Row(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                            children: <Widget>[
                                                                              Text(
                                                                                delegate!.OPDate,
                                                                                style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              ),
                                                                              Text(
                                                                                value.regdate != null ? value.regdate! : "NA",
                                                                                style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              ),
                                                                            ]),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),

                                                        // For Vitals

                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              left: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005),
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.008,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0),
                                                          width:
                                                              double.infinity,
                                                          // height: SizeConfig.blockSizeVertical * 15,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.005),
                                                            color: Color(
                                                                0xffEFF7FF),
                                                            border: Border.all(
                                                              color: Color(
                                                                  0xffB7E2FF),
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.001,
                                                            ),
                                                          ),

                                                          child: Column(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.005,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.005,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0),
                                                                  width: double
                                                                      .infinity,
                                                                  child: Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Container(
                                                                          padding: EdgeInsets.only(
                                                                              left: MediaQuery.of(context).size.height * 0.00,
                                                                              right: 0,
                                                                              top: MediaQuery.of(context).size.height * 0.0,
                                                                              bottom: MediaQuery.of(context).size.height * 0.010),
                                                                          child: Row(
                                                                              // mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Expanded(
                                                                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: <Widget>[
                                                                                    Container(
                                                                                      padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.00, right: MediaQuery.of(context).size.height * 0.005, top: MediaQuery.of(context).size.height * 0.0, bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                      child: Text(
                                                                                        delegate!.Vitals,
                                                                                        style: TextStyle(
                                                                                            // color: Colors.blue[600],
                                                                                            color: Colors.black87,
                                                                                            fontWeight: FontWeight.bold,
                                                                                            fontSize: MediaQuery.of(context).size.height * 0.026),
                                                                                      ),
                                                                                    ),
                                                                                  ]),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Respiratoryrate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.respRate != null ? value.respRate! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Pulserate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.pulse != null ? value.pulse! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPLeft,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bpl != null ? value.bpl! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPRight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bpr != null ? value.bpr! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Height,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.height != null ? value.height! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Weight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.weight != null ? value.weight! : "", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.010),
                                                                  child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      children: <Widget>[
                                                                        Expanded(
                                                                          flex:
                                                                              9,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BMI,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.bmi != null ? value.bmi! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex:
                                                                              8,
                                                                          child: Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Tempature,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(value.temp != null ? value.temp! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.022), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .ChiefComplaint,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.complaints !=
                                                                          null
                                                                      ? value
                                                                          .complaints!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Diagnosis,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.diagnosis !=
                                                                          null
                                                                      ? value
                                                                          .diagnosis!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        /*    Container(
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                              MainAxisSize.max,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[
                                                                Text(
                                                                  "Surgery : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value
                                                                      .surgery !=
                                                                      null
                                                                      ? value
                                                                      .surgery
                                                                      : "Surgery",
                                                                  style: TextStyle(
                                                                      color:
                                                                      Colors
                                                                          .black87,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                ),
                                                              ]),
                                                        ),*/

                                                        /* Container(
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                              MainAxisSize.max,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[
                                                                Text(
                                                                  "Amount : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value
                                                                      .surgery !=
                                                                      null
                                                                      ? value
                                                                      .surgery
                                                                      : "Amount",
                                                                  style: TextStyle(
                                                                      color:
                                                                      Colors
                                                                          .black87,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                ),
                                                              ]),
                                                        ),
                                                                  */

                                                        /*  Container(
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.015),
                                                          child: Row(
                                                              mainAxisSize:
                                                              MainAxisSize.max,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[
                                                                Text(
                                                                  "View Investigations",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue[900],
                                                                      fontWeight: FontWeight
                                                                          .bold,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.028),
                                                                  overflow: TextOverflow
                                                                      .ellipsis,
                                                                ),

                                                              ]),
                                                        ),*/

                                                        /*  Container(
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.010),
                                                          child: Row(
                                                              mainAxisSize:
                                                              MainAxisSize.max,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[
                                                                Text(
                                                                  "Followup Date : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow: TextOverflow
                                                                      .ellipsis,
                                                                ),
                                                                Text(
                                                                    value
                                                                        .followupDate !=
                                                                        null
                                                                        ? value
                                                                        .followupDate
                                                                        : "",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black87,
                                                                        fontSize: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.022),
                                                                    overflow: TextOverflow
                                                                        .ellipsis),
                                                              ]),
                                                        ),*/

                                                        /*   Container(
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.010),
                                                          child: Row(
                                                              mainAxisSize:
                                                              MainAxisSize.max,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[
                                                                Text(
                                                                  "Followup Amount : ",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow: TextOverflow
                                                                      .ellipsis,
                                                                ),
                                                                Text(
                                                                    value
                                                                        .followupAmount !=
                                                                        null
                                                                        ? value
                                                                        .followupAmount
                                                                        : "",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black87,
                                                                        fontSize: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.022),
                                                                    overflow: TextOverflow
                                                                        .ellipsis),
                                                              ]),
                                                        ),*/

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .illness,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.illness !=
                                                                          null
                                                                      ? value
                                                                          .illness!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .PastHistory,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.pastHistory !=
                                                                          null
                                                                      ? value
                                                                          .pastHistory!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.010),
                                                          child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Prescription,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                ),
                                                                Text(
                                                                  value.prescription !=
                                                                          null
                                                                      ? value
                                                                          .prescription!
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black54,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.020),
                                                                ),
                                                              ]),
                                                        ),

                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery
                                                                          .of(
                                                                              context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.0,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: <Widget>[
                                                                Text(
                                                                  delegate
                                                                      .Habits,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.022),
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                                Flexible(
                                                                  child: Text(
                                                                    value.habits !=
                                                                            null
                                                                        ? value
                                                                            .habits!
                                                                        : "NA",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black54,
                                                                        fontSize:
                                                                            MediaQuery.of(context).size.height *
                                                                                0.020),
                                                                    /* overflow: TextOverflow
                                                              .ellipsis*/
                                                                  ),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                              itemCount: 1,
                            ),
                            // ),
                          )
                        : Container(),
                    recentOPCase.length > 0
                        ? Container()
                        : Container(
                            padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.010,
                            ),
                            child: SizedBox(
                                width: SizeConfig.blockSizeHorizontal * 95,
                                height: SizeConfig.blockSizeVertical * 6,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      vertical:
                                          MediaQuery.of(context).size.height *
                                              0.002,
                                      horizontal:
                                          MediaQuery.of(context).size.height *
                                              0.006,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.014,
                                      ),
                                    ),
                                    backgroundColor: Colors
                                        .white, // Optional: Set your button color
                                    foregroundColor: Colors
                                        .black54, // Optional: Text/Icon color
                                  ),
                                  onPressed: () {},
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: <Widget>[
                                      Expanded(
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                delegate!.NOOPCasesFound,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ]),
                                      ),
                                    ],
                                  ),
                                )),
                          ),
                  ],
                ),
              ),
            );
          }
          /*else if (snapshot.hasError) {
              customalert.showError(context);
              return Container();
            }*/
          /*  else if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }*/
          /* else if (!snapshot.hasData || snapshot.data.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }*/

          return Center(child: CircularProgressIndicator());
        },
      )),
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
                              image: AssetImage("assets/homebottombardark.png"),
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
            selectedItemColor: Colors.blue[900],
            selectedFontSize: 12,
            onTap: _onItemTapped,
          )),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
        /*Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Main"),
          ),
              (Route route) => false,
        );*/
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
      // print(selected);
    });
  }
}
