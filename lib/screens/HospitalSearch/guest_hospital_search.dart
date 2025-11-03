import 'package:intl/intl.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/Alerts/customhospitalspecialitieslistalert.dart';
import 'package:ysraarogyasri_app/MyWidgets/AppBarPainter.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/HospitalSearchDist/hospitalsearch_dist.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/Specialities/specialities_page.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/displayfinallist.dart';
import 'package:ysraarogyasri_app/models/displayfinallistmain.dart';
import 'package:ysraarogyasri_app/models/getdistricts.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmain.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';
import 'package:ysraarogyasri_app/models/hospital_mithra_contactnumber.dart';
import 'package:ysraarogyasri_app/models/hospitalcountrylist.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/HospitalSearch/hospital_Spacialities.dart';
import 'package:ysraarogyasri_app/screens/Maps/googlemapsmain.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

import '../../SearchInDropDown/HospitalSearchMandal/hospitalsearch_mandal.dart';
import '../../models/GetMandalListMain.dart';

class GuestHospitalSearchScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _GuestHospitalSearchScreenState createState() =>
      _GuestHospitalSearchScreenState();
}

class _GuestHospitalSearchScreenState extends State<GuestHospitalSearchScreen> {
  int _selectedIndex = 1;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  TextEditingController searchEditTextController = TextEditingController();
  List<GetDistrictsForHospitals> districtlistmain = [];
  String? districtcodecodeval = null;
  String? mandalcodecodeval = null;
  String? specialitiescodeval = null;
  GetDistrictsForHospitals? getdistrictsreturnedval;
  GetDistrictsForHospitals? getdistricts;
  List<GetSpecialities> specialitieslistmain = [];
  GetSpecialities? getspecialities;
  GetSpecialities? getspecialitiesreturnedval;
  String? myselecteddistrict;
  String? myselectedspeciality;

  List<HospitalCountyMasterList> counrtylistmain = [];
  List<MandalMasterList> mandallistmain = [];
  HospitalCountyMasterList? getcountries;
  MandalMasterList? getmandals;
  MandalMasterList? getmandalsreturnedval;

  String? mystatetype;
  List<GetFinalList> displayfinallistmain = [];
  List<GetFinalList> displayfinallistmainaftersearch = [];
  CustomAlert customalertfortoken = new CustomAlert();
  GetFinalList gethospitalsnew = new GetFinalList();
  ExceptionHandle excep = new ExceptionHandle();
  ProgressDialog? progressDialog;
  String? ErrorMessage;
  String? locale;

  List stateList = [
    "Andhra Pradesh",
    "Karnataka",
    "Tamil Nadu",
    "Telangana",
  ];

  // NOT USED
  GetFinalList displayfinallist = new GetFinalList();
  CustomHospitalsSpecialitiesListAlert customalert =
      new CustomHospitalsSpecialitiesListAlert();

  Map<String, String> selectedValueMap = Map();

  @override
  void initState() {
    selectedValueMap["local"] = null ?? '';
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    setState(() {
      DoAPICallforStatedetails();
      DoAPICallforSpecialitiesdetails();
    });
  }

  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        displayfinallist = displayfinallistmain[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        /*   if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())) {
          setState(() {
            displayfinallistmainaftersearch.add(displayfinallistmain[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
        }*/

        if (displayfinallist.hospName != null ||
            displayfinallist.hospName == "") {
          String stringcontainingval = displayfinallist.hospName == null
              ? ""
              : displayfinallist.hospName!;
          if (stringcontainingval.toLowerCase().contains(query.toLowerCase())) {
            setState(() {
              displayfinallistmainaftersearch.add(displayfinallistmain[i]);
              int i1 = displayfinallistmainaftersearch.length;
              int i2 = displayfinallistmainaftersearch.length;
            });
          }
        }
      }
    } else {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        setState(() {
          displayfinallistmainaftersearch.add(displayfinallistmain[i]);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    getdistricts = new GetDistrictsForHospitals();

    locale = Intl.getCurrentLocale();
    // print(locale);

    setState(() {
      if (locale != "en") {
        stateList = [
          "ఆంధ్రప్రదేశ్",
          "కర్ణాటక",
          "తమిళనాడు",
          "తెలంగాణ",
        ];
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.blue,
      appBar: AppBar(
        bottomOpacity: 0.0,
        elevation: 0.0,
        title: Text(
          delegate!.Hospitals,

          // Text("Hospital Search",

          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        // leading: Icon(Icons.menu),
        // backgroundColor: Colors.redAccent,

        /* actions: <Widget>[
            IconButton(
                icon: SvgPicture.asset("assets/home2.svg",
                    width: MediaQuery.of(context).size.height * 0.040),
                onPressed: () => {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) =>
                          NavigationHomeScreen("GuestHome"),
                    ),
                        (Route route) => false,
                  ),
                }),
          ]*/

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
        color: Colors.white,
        child:

            /* FutureBuilder<dynamic>(
            future: apiService.getSpecialitylist(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {

                */ /*specialitieslistmain = snapshot.data.getspecialities;
                for (int i = 0; i < snapshot.data.getspecialities.length; i++) {
                  getspecialities = specialitieslistmain[i];
                }*/ /*

                try {

                  if (snapshot.data.getspecialities.isEmpty) {
                    specialitieslistmain = snapshot.data.getspecialities;
                    for (int i = 0; i < snapshot.data.getspecialities.length; i++) {
                      getspecialities = specialitieslistmain[i];
                    }
                  }
                } catch (_) {

                  excep = snapshot.data;

                  if (excep.ErrorMessage != null) {
                    ErrorMessage = excep.ErrorMessage;
                    Fluttertoast.showToast(
                        msg: ErrorMessage??"null", toastLength: Toast.LENGTH_SHORT);
                    */ /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);*/ /*
                    return Container();
                  }

                  else {
                    customalertfortoken.showError(context);
                    return Container();
                  }


                }

                specialitieslistmain = snapshot.data.getspecialities;
                for (int i = 0; i < snapshot.data.getspecialities.length; i++) {
                  getspecialities = specialitieslistmain[i];
                }

                */ /*  return Material(
                  child: FutureBuilder<GetDistrictMain>(
                    future: apiService.getdistrictslist(),
                    builder: (context, snapshot) {

                      if (snapshot.hasData) {
                        districtlistmain = snapshot.data.getdistricts;
                        for (int i = 0;
                            i < snapshot.data.getdistricts.length;
                            i++) {
                          getdistricts = districtlistmain[i];
                        }*/ /*


                return*/

            // REPLACE COLUMN WITH LISTVIEW IF U NEED FULL SCREEN CROLL

            Column(
          children: <Widget>[
            Container(
              color: Colors.blue,
              child: Container(
                height: SizeConfig.blockSizeVertical * 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(
                        MediaQuery.of(context).size.height * 0.018),
                    topLeft: Radius.circular(
                        MediaQuery.of(context).size.height * 0.018),
                  ),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.015,
                            right: MediaQuery.of(context).size.height * 0.015,
                            bottom: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.015),
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.00,
                            right: MediaQuery.of(context).size.height * 0.0,
                            top: MediaQuery.of(context).size.height * 0.010,
                            bottom: MediaQuery.of(context).size.height * 0.015),
                        height: SizeConfig.blockSizeVertical * 29,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.018),
                          color: Colors.blue,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            //SizedBox(height: SizeConfig.blockSizeVertical * 02),
                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.025,
                                    right: MediaQuery.of(context).size.height *
                                        0.025,
                                    top: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.004),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(spreadRadius: 1),
                                    ],
                                  ),
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.015,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.015,
                                      top: MediaQuery.of(context).size.height *
                                          0.005),
                                  // color: Colors.white,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Expanded(
                                        child: DropdownButtonHideUnderline(
                                          child: ButtonTheme(
                                            alignedDropdown: true,
                                            child: DropdownButton<String>(
                                              isExpanded: true,
                                              value: mystatetype,
                                              iconSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.040,
                                              icon: (null),
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022,
                                              ),
                                              hint: Text(
                                                delegate!.SelectState,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  mystatetype = newValue;
                                                  myselecteddistrict = null;
                                                  districtcodecodeval = null;
                                                  mandalcodecodeval = null;
                                                  specialitiescodeval = null;

                                                  displayfinallistmain.clear();
                                                  displayfinallistmainaftersearch
                                                      .clear();

                                                  DoAPICallForDistSpeci();
                                                  progressDialog?.showMaterial(
                                                      title: "Loading Data",
                                                      message: "Please wait");

                                                  // print(mystatetype);
                                                });
                                              },
                                              items: counrtylistmain
                                                      ?.map((getcountries) {
                                                    return new DropdownMenuItem(
                                                      child: new Text(
                                                        getcountries.name !=
                                                                null
                                                            ? "${getcountries.name}"
                                                            : "Speciality Name",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      value: getcountries.id
                                                          .toString(),
                                                    );
                                                  })?.toList() ??
                                                  [],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            /* Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.014),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselecteddistrict,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.040,
                                                  // icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  hint: Text(
                                                    delegate!.SelectDistrict,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      myselecteddistrict = newValue;
                                                      myselectedspeciality = null;
                                                      specialitiescodeval = null;
                                                      DoAPICall();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                              "Please wait");
                                                      // print(myselecteddistrict);
                                                    });
                                                  },
                                                  items: districtlistmain
                                                          ?.map((getdistricts) {
                                                        String slocname =
                                                            getdistricts.locId;
                                                        // print(slocname);
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            getdistricts.locName !=
                                                                    null
                                                                ? "${getdistricts.locName}"
                                                                : "District Name",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          value: getdistricts
                                                              .locId
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
                                                      [],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),*/

                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.025,
                                    right: MediaQuery.of(context).size.height *
                                        0.025,
                                    top: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.004),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(spreadRadius: 1),
                                    ],
                                  ),
                                  padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.015,
                                    right: MediaQuery.of(context).size.height *
                                        0.015,
                                    top: MediaQuery.of(context).size.height *
                                        0.00,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.010,
                                  ),
                                  // color: Colors.white,
                                  child: buildSearchDistricts(
                                      delegate.SelectDistrict,
                                      delegate.PleaseSelectState),
                                ),
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.025,
                                    right: MediaQuery.of(context).size.height *
                                        0.025,
                                    top: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.004),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(spreadRadius: 1),
                                    ],
                                  ),
                                  padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.015,
                                    right: MediaQuery.of(context).size.height *
                                        0.015,
                                    top: MediaQuery.of(context).size.height *
                                        0.00,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.010,
                                  ),
                                  // color: Colors.white,
                                  child: buildSearchMandals(
                                      delegate!.SelectMandal,
                                      delegate!.PleaseSelectDistrict),
                                ),
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.025,
                                    right: MediaQuery.of(context).size.height *
                                        0.025,
                                    top: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.005),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.004),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(spreadRadius: 1),
                                    ],
                                  ),
                                  padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.015,
                                    right: MediaQuery.of(context).size.height *
                                        0.015,
                                    top: MediaQuery.of(context).size.height *
                                        0.00,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.010,
                                  ),
                                  // color: Colors.white,
                                  child: buildSearchSpecialities(
                                      delegate!.SelectSpecialty),
                                ),
                              ),
                            ),

                            /*  Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        right:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        top:
                                        MediaQuery.of(context).size.height *
                                            0.005,
                                        bottom:
                                        MediaQuery.of(context).size.height *
                                            0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular( MediaQuery.of(context).size.height * 0.014),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child:
                                                DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselectedspeciality,
                                                  iconSize: MediaQuery.of(context).size.height * 0.040,
                                                  icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022,
                                                  ),
                                                  hint:
                                                  Text(delegate!.SelectSpecialty, overflow: TextOverflow.ellipsis,),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      myselectedspeciality =
                                                          newValue;
                                                      DoAPICall();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                          "Please wait");
                                                      // print(myselectedspeciality);
                                                    });
                                                  },
                                                  items: specialitieslistmain
                                                      ?.map(
                                                          (getspecialities) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            getspecialities
                                                                .disMainName !=
                                                                null
                                                                ? "${getspecialities.disMainName}"
                                                                : "Speciality Name",
                                                            overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                          ),
                                                          value: getspecialities
                                                              .disMainId
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
                                                      [],
                                                ),

                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),*/

                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  mystatetype = null;
                                  myselecteddistrict = null;
                                  districtcodecodeval = null;
                                  mandalcodecodeval = null;
                                  specialitiescodeval = null;
                                  displayfinallistmain.clear();
                                  displayfinallistmainaftersearch.clear();
                                  searchEditTextController.text = "";
                                });
                              },
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.045,
                                margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.320,
                                  top: MediaQuery.of(context).size.height *
                                      0.005,
                                  bottom:
                                      MediaQuery.of(context).size.height * 0.00,
                                  right: MediaQuery.of(context).size.height *
                                      0.020,
                                ),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        stops: [0.5, 0.9],
                                        colors: [Colors.white, Colors.white])),
                                alignment: Alignment.center,
                                // height:
                                // MediaQuery.of(context).size.height * 0.070,
                                /* child: TextButton(
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            onPressed: () async {

                            },*/

                                child: Text(delegate!.clear,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Color(0xFF2169B2),
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.018)),

                                // ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // For Search
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.height * 0.007,
                  vertical: 0.0),
              child: Card(
                child: Container(
                  child: TextFormField(
                    autofocus: false,
                    controller: searchEditTextController,
                    inputFormatters: [
                      // LengthLimitingTextInputFormatter(15),
                      /*FilteringTextInputFormatter.allow(
                                  RegExp('[a-zA-Z0-9 ]'))*/
                    ],
                    keyboardType: TextInputType.text,
                    onChanged: (value) {
                      setState(() {
                        filterSearchResults(value);
                      });
                    },
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(
                            MediaQuery.of(context).size.height * 0.007)),
                        borderSide: BorderSide(color: Color(0xFFB7E2FF)),
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(
                              MediaQuery.of(context).size.height * 0.007)),
                          borderSide: BorderSide(color: Colors.grey)),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal:
                              MediaQuery.of(context).size.height * 0.022,
                          vertical: MediaQuery.of(context).size.height * 0.016),
                      hintText: delegate!.Onlysearch,
                      // border: InputBorder.none,
                      prefixIcon: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.search, color: Color(0xFFB7E2FF))),
                    ),
                  ),
                ),
              ),
            ),

            /*  Visibility(
                      visible: displayfinallistmainaftersearch.isEmpty ||
                              displayfinallistmainaftersearch == null
                          ? true
                          : false,
                      child: Container(
                          margin: EdgeInsets.only(
                              top: 5, left: 15, right: 10, bottom: 5),
                          child: Center(
                              child: Text(
                                  'Please Select Correct District and Speciality',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.025,
                                  )))),
                    ),*/

            Expanded(
              child: ListView.builder(
                physics: ScrollPhysics(),
                // physics: const AlwaysScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: displayfinallistmainaftersearch.length,
                itemBuilder: (BuildContext context, int index) {
                  for (int i = 0;
                      i < displayfinallistmainaftersearch.length;
                      i++) {
                    gethospitalsnew = displayfinallistmainaftersearch[i];
                  }

                  return Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.height * 0.006,
                        vertical: 0.0),
                    color: Colors.blueGrey[50],
                    child: Card(
                      color: Colors.white,
                      child: Container(
                        height: SizeConfig.blockSizeVertical * 17,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.006,
                            right: MediaQuery.of(context).size.height * 0.006,
                            top: MediaQuery.of(context).size.height * 0.006),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              displayfinallistmainaftersearch[index].hospName !=
                                      null
                                  ? displayfinallistmainaftersearch[index]
                                      .hospName!
                                  : "Hospital Name",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.022,
                                color: Color(0xFF445063),
                              ),
                            ),
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.006),
                                child: Text(
                                  gethospitalsnew.district != null
                                      ? displayfinallistmainaftersearch[index]
                                          .district!
                                      : "District Name",
                                  style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      color: Color(0xFF5C6B81),
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.018),
                                  overflow: TextOverflow.ellipsis,
                                )),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                GestureDetector(
                                  onTap: () async {
                                    /* showDialog(
                                        context: context,
                                        builder: (BuildContext context) => HospitalSpecialities(),
                                      );*/

                                    customalert.showSpecialities(
                                        context,
                                        displayfinallistmainaftersearch[index]
                                            .hospId!,
                                        delegate!.OnlySpecialities,
                                        displayfinallistmainaftersearch[index]
                                            .hospName!);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width:
                                            MediaQuery.of(context).size.height *
                                                0.002,
                                        // assign the color to the border color
                                        color: Color(0xffB7E2FF),
                                      ),
                                      color: Color(0xffE0F2F1),
                                      borderRadius: BorderRadius.circular(05),
                                    ),
                                    height: MediaQuery.of(context).size.height *
                                        0.042,
                                    // color:Colors.green[100],
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.00),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: <Widget>[
                                          /* IconButton(
                                              icon: Image.asset('assets/ysr.png',
                                                width: SizeConfig.blockSizeHorizontal * 115,
                                                height:SizeConfig.blockSizeHorizontal * 115 ,
                                              ),
                                              onPressed: () => {}),*/

                                          Container(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.025,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.025,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                                    image: AssetImage(
                                                        "assets/specialities.png"),
                                                    fit: BoxFit.fill)),
                                          ),

                                          /* Icon(  Icons.call,
                                              color: Color(0xff036c33),
                                              size:  MediaQuery.of(context).size.height * 0.035),*/

                                          // SizedBox(width: width * 0.02), // give it width

                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.005,
                                                    right:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.005,
                                                    top: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.00,
                                                    bottom:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.00),
                                                child: Text(
                                                  delegate!.OnlySpecialities,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xff2169B2),
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.left,
                                                ),
                                              ),
                                            ],
                                          )
                                        ]),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(top: 0, bottom: 0),
                                  child: GestureDetector(
                                    onTap: () async {
                                      if (displayfinallistmainaftersearch[index]
                                              .mitraPhone1 !=
                                          null) {
                                        // launch(('tel:{9482510560}'));
                                        launch(("tel:  " +
                                            displayfinallistmainaftersearch[
                                                    index]
                                                .mitraPhone1!));
                                      } else {
                                        Fluttertoast.showToast(
                                            msg: "Mithra Contact not Found",
                                            toastLength: Toast.LENGTH_SHORT);
                                      }

                                      // GetMithraContactNumber(displayfinallistmainaftersearch[index].hospId);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: <Widget>[
                                        Icon(
                                          Icons.call,
                                          size: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.026,
                                          color: Color(0xFF737F92),
                                        ),
                                        Text(
                                          delegate!.MithraContact,
                                          style: TextStyle(
                                              color: Color(0xFF5C6B81),
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                /*   Container(
                                    padding: EdgeInsets.only(
                                        top: 0, bottom: 0),
                                    child: GestureDetector(
                                      onTap: () async {
                                        if (displayfinallistmainaftersearch[
                                        index]
                                            .hospContactNo !=
                                            null) {
                                          // launch(('tel:{9482510560}'));
                                          launch(("tel:  " +
                                              displayfinallistmainaftersearch[
                                              index]
                                                  .hospContactNo));
                                        } else {
                                          Fluttertoast.showToast(
                                              msg:
                                              "Hospital Contact not Found",
                                              toastLength: Toast
                                                  .LENGTH_SHORT);
                                        }
                                        },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[

                                          Icon(
                                            Icons.call,
                                            size: MediaQuery.of(
                                                context)
                                                .size
                                                .height *
                                                0.026,
                                            color:  Color(0xFF737F92),
                                          ),



                                          Text(
                                            delegate!.HospitalContact,
                                            style: TextStyle(
                                                color:  Color(0xFF5C6B81),
                                                fontSize: MediaQuery.of(
                                                    context)
                                                    .size
                                                    .height *
                                                    0.022),
                                            overflow: TextOverflow
                                                .ellipsis,
                                          ),

                                        ],
                                      ),
                                    ),
                                  ),*/

                                Container(
                                  margin: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.0,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.0,
                                      top: MediaQuery.of(context).size.height *
                                          0.00,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.00),
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.0,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.0,
                                      top: MediaQuery.of(context).size.height *
                                          0.005,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: IconButton(
                                      icon: Icon(
                                        Icons.directions,
                                        color: Colors.green,
                                        size:
                                            MediaQuery.of(context).size.height *
                                                0.052,
                                      ),
                                      onPressed: () async {
                                        /* if (displayfinallistmainaftersearch[index].lattitude != null &&
                                                        displayfinallistmainaftersearch[index].longtitude != null) {
                                                      double latitudeval = double.parse(displayfinallistmainaftersearch[index].lattitude);
                                                      double longitudeval = double.parse(displayfinallistmainaftersearch[index].longtitude );

                                                      openMap(latitudeval, longitudeval );
                                                    } else {
                                                      Fluttertoast.showToast(msg: 'LatLng Not Found for this Hospital',
                                                          toastLength: Toast.LENGTH_LONG);
                                                    }*/

                                        if (displayfinallistmainaftersearch[
                                                        index]
                                                    .lattitude !=
                                                null &&
                                            displayfinallistmainaftersearch[
                                                        index]
                                                    .longtitude !=
                                                null) {
                                          /* Navigator.push(context,
                                                MaterialPageRoute(
                                                    builder: (context) => MyGoogleMaps(
                                                        lat: displayfinallistmainaftersearch[index].lattitude,
                                                        lng: displayfinallistmainaftersearch[index].longtitude)),
                                              );*/

                                          openMap(
                                              double.parse(
                                                  displayfinallistmainaftersearch[
                                                          index]
                                                      .lattitude!),
                                              double.parse(
                                                  displayfinallistmainaftersearch[
                                                          index]
                                                      .longtitude!));
                                        } else {
                                          Fluttertoast.showToast(
                                              msg:
                                                  'LatLng Not Found for this Hospital',
                                              toastLength: Toast.LENGTH_LONG);
                                        }
                                      }),
                                ),
                              ],
                            ),

                            /* Expanded(

                              flex: 3,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: <Widget>[







                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: <Widget>[


                                      Container(

                                        padding: EdgeInsets.only(
                                            top: 0, bottom: 0),
                                        child: GestureDetector(
                                          onTap: () async {
                                            if (displayfinallistmainaftersearch[
                                            index]
                                                .mitraPhone1 !=
                                                null) {
                                              // launch(('tel:{9482510560}'));
                                              launch(("tel:  " +
                                                  displayfinallistmainaftersearch[
                                                  index]
                                                      .mitraPhone1));
                                            } else {
                                              Fluttertoast.showToast(
                                                  msg:
                                                  "Mithra Contact not Found",
                                                  toastLength: Toast
                                                      .LENGTH_SHORT);
                                            }

                                            // GetMithraContactNumber(displayfinallistmainaftersearch[index].hospId);
                                          },
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[

                                              Icon(
                                                Icons.call,
                                                size: MediaQuery.of(
                                                    context)
                                                    .size
                                                    .height *
                                                    0.024,
                                              ),



                                              Text(
                                                delegate!.MithraContact,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(
                                                        context)
                                                        .size
                                                        .height *
                                                        0.022),
                                                overflow: TextOverflow
                                                    .ellipsis,
                                              ),

                                            ],
                                          ),
                                        ),
                                      ),









                                      Container(
                                        padding: EdgeInsets.only(
                                            top: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.012,
                                            bottom:
                                            MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.012),
                                        child: GestureDetector(
                                          onTap: () {
                                            if (displayfinallistmainaftersearch[
                                            index]
                                                .hospContactNo !=
                                                null) {
                                              // launch(('tel:{9482510560}'));
                                              launch(("tel:  " +
                                                  displayfinallistmainaftersearch[
                                                  index]
                                                      .hospContactNo));
                                            } else {
                                              Fluttertoast.showToast(
                                                  msg:
                                                  "Hospital Contact not Found",
                                                  toastLength: Toast
                                                      .LENGTH_SHORT);
                                            }
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceAround,
                                            children: <Widget>[
                                              Text(
                                                delegate
                                                    .HospitalContact,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(
                                                        context)
                                                        .size
                                                        .height *
                                                        0.022),
                                                overflow: TextOverflow
                                                    .ellipsis,
                                              ),
                                              CircleAvatar(
                                                child: Icon(
                                                  Icons.call,
                                                  size: MediaQuery.of(
                                                      context)
                                                      .size
                                                      .height *
                                                      0.014,
                                                ),
                                                minRadius:
                                                MediaQuery.of(
                                                    context)
                                                    .size
                                                    .height *
                                                    0.014,
                                                backgroundColor: Colors
                                                    .blue.shade600,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.only(
                                            top: 0, bottom: 0),
                                        child: GestureDetector(
                                          onTap: () {
                                            customalert.showSpecialities(context,
                                                displayfinallistmainaftersearch[index].hospId, delegate!.specialitiesavailabletag, delegate!.OKTAG );
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,
                                            children: <Widget>[
                                              Text(
                                                delegate!.OnlySpecialities,
                                                textAlign:
                                                TextAlign.start,
                                                style: TextStyle(
                                                    color: Colors.blue,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontSize: MediaQuery.of(
                                                        context)
                                                        .size
                                                        .height *
                                                        0.022),
                                                overflow: TextOverflow
                                                    .ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      */ /*Container(
                                                padding: EdgeInsets.only(
                                                    top: 0, bottom: 0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceAround,
                                                  children: <Widget>[
                                                    RaisedButton(
                                                      padding:  EdgeInsets
                                                          .symmetric(
                                                          vertical: MediaQuery.of(context).size.height * 0.002,
                                                          horizontal: MediaQuery.of(context).size.height * 0.006),
                                                      shape:
                                                      RoundedRectangleBorder(
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(
                                                              MediaQuery.of(context).size.height * 0.014)),
                                                      onPressed: () {
                                                        if(displayfinallistmainaftersearch[index].lattitude != null &&  displayfinallistmainaftersearch[index].longtitude != null)
                                                        {
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (context) => MyGoogleMaps(
                                                                    lat: displayfinallistmainaftersearch[index].lattitude,
                                                                    lng: displayfinallistmainaftersearch[index].longtitude)),
                                                          );
                                                        }else {
                                                          Fluttertoast.showToast(msg: 'LatLng Not Found for this Hospital', toastLength: Toast.LENGTH_LONG);
                                                        }
                                                      },
                                                      color: Colors.black45,
                                                      textColor: Colors.white,
                                                      child: Row(
                                                        mainAxisSize:
                                                        MainAxisSize.min,
                                                        children: <Widget>[
                                                          Text(
                                                            delegate!.GetDirections,
                                                            style: TextStyle(
                                                                fontWeight:
                                                                FontWeight
                                                                    .bold,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022),
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                          SizedBox(
                                                              width: MediaQuery.of(context).size.height * 0.028),
                                                          Container(
                                                            padding:
                                                            const EdgeInsets
                                                                .all(0.0),
                                                            child: Icon(
                                                              Icons
                                                                  .directions,
                                                              color: Colors.white,
                                                              size: MediaQuery.of(context).size.height * 0.022,
                                                            ),
                                                            */ /* */ /* decoration: BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0)),*/ /* */ /*
                                                          )
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),*/ /*

                                      IconButton(

                                          icon: Icon(
                                            Icons.directions,
                                            color: Colors.orangeAccent,
                                            size: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.052,
                                          ),
                                          onPressed: () async {





                                            */ /* if (displayfinallistmainaftersearch[index].lattitude != null &&
                                                        displayfinallistmainaftersearch[index].longtitude != null) {
                                                      double latitudeval = double.parse(displayfinallistmainaftersearch[index].lattitude);
                                                      double longitudeval = double.parse(displayfinallistmainaftersearch[index].longtitude );

                                                      openMap(latitudeval, longitudeval );
                                                    } else {
                                                      Fluttertoast.showToast(msg: 'LatLng Not Found for this Hospital',
                                                          toastLength: Toast.LENGTH_LONG);
                                                    }*/ /*






                                            if (displayfinallistmainaftersearch[index].lattitude != null &&
                                                displayfinallistmainaftersearch[index].longtitude != null) {

                                             */ /* Navigator.push(context,
                                                MaterialPageRoute(
                                                    builder: (context) => MyGoogleMaps(
                                                        lat: displayfinallistmainaftersearch[index].lattitude,
                                                        lng: displayfinallistmainaftersearch[index].longtitude)),
                                              );*/ /*

                                              openMap(double.parse(displayfinallistmainaftersearch[index].lattitude), double.parse(displayfinallistmainaftersearch[index].longtitude)
                                                   );



                                            } else {
                                              Fluttertoast.showToast(msg: 'LatLng Not Found for this Hospital',
                                                  toastLength: Toast.LENGTH_LONG);
                                            }




                                          }),


                                    ],
                                  ),
                                ],
                              ),
                            ),*/
                          ],
                        ),
                      ),
                    ),
                  );

                  /*
                                  ListTile(
                                  title: Text(gethospitalsnew.hospName),
                                  subtitle: Text(gethospitalsnew.district),
                                );*/
                },
              ),
            ),

            // createListView(context),
          ],
        ),

        /* */ /*}
                      return Center(child: CircularProgressIndicator());
                    },
                  ),
                );*/ /*

                */ /*   // below for hospital list
                        }
                        return Center(
                            child: CircularProgressIndicator());
                      }),
                );*/ /*

              }

              return Center(child: CircularProgressIndicator());
            }),*/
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
                            image:
                                AssetImage("assets/hospitalbottombardark.png"),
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
          selectedItemColor: Colors.blue,
          selectedFontSize: 12,
          onTap: _onItemTapped,
        ),
      ),
    );
  }

  static Future<void> openMap(double latitude, double longitude) async {
    String googleUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunch(googleUrl) != null) {
      await launch(googleUrl);
    } else {
      throw 'Could not open the map.';
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHome"),
          ),
          (Route route) => false,
        );
      } else if (selected == 1) {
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

  void DoAPICall() {
    mandalcodecodeval = null ?? '';
    displayfinallistmain.clear();
    displayfinallistmainaftersearch.clear();
    mandallistmain = null ?? [];
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String? s1 = myselecteddistrict;
        String? s2 = myselectedspeciality;

        //==========> Based On only district

        if (districtcodecodeval != null && specialitiescodeval == null) {
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrict(myselecteddistrict);
          var user =
              await apiService.getHospitalslistondistrict(districtcodecodeval!);

          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;
                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }

                DoAPICallforMandaldetails(districtcodecodeval!);
              });
              progressDialog?.dismiss();
              /*final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage != null) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
        } else if (districtcodecodeval == null && specialitiescodeval != null) {
          progressDialog?.dismiss();
        } else {
          //========> Based On Both District and Speciality
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrictonspeciality(myselecteddistrict, specialitiescodeval!);
          var user = await apiService.getHospitalslistondistrictonspeciality(
              districtcodecodeval!, specialitiescodeval!);

          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;

                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }
              });
              progressDialog?.dismiss();
              /*final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage != null) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallwithOnlyMandal() {
    displayfinallistmain.clear();
    displayfinallistmainaftersearch.clear();
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String? s1 = myselecteddistrict;
        String? s2 = myselectedspeciality;

        //==========> Based On only mandal
        if (mandalcodecodeval != null && specialitiescodeval == null) {
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrict(myselecteddistrict);
          var user =
              await apiService.getHospitalslistonmandal(mandalcodecodeval!);
          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;
                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }

                // DoAPICallforMandaldetails(districtcodecodeval!);
              });
              progressDialog?.dismiss();
              /*final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage != null) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
        }

        //==========> Based On mandal and speciality
        else if (mandalcodecodeval != null && specialitiescodeval != null) {
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrict(myselecteddistrict);
          var user = await apiService.getHospitalslistonmandalspeciality(
              mandalcodecodeval!, specialitiescodeval!);
          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;
                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }
                // DoAPICallforMandaldetails(districtcodecodeval!);
              });
              progressDialog?.dismiss();
              /*final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage != null) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForDistSpeci() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (mystatetype != "" && mystatetype != null) {
          var user = await apiService.getdistrictslistbystate(mystatetype!);

          try {
            if (user.getdistricts.isEmpty) {
              setState(() {
                districtlistmain = user.getdistricts;
                for (int i = 0; i < user.getdistricts.length; i++) {
                  getdistricts = districtlistmain[i];
                }
              });
              progressDialog?.dismiss();
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage != null) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
            progressDialog?.dismiss();
          }

          setState(() {
            districtlistmain = user.getdistricts;
            for (int i = 0; i < user.getdistricts.length; i++) {
              getdistricts = districtlistmain[i];
            }
          });

          progressDialog?.dismiss();
        } else {
          final snackBar = SnackBar(content: Text("Select State"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  /* void DoAPICallForDistSpeci() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = mystatetype;

        //==========> Based On State get District and Speciality
        if (mystatetype != "" && mystatetype != null) {

          final GetDistrictMainForHospitals user = await apiService.getdistrictslistbystate(mystatetype);

          if (user.getdistricts.isNotEmpty) {
            districtlistmain = user.getdistricts;
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }

       */ /* else if (mystatetype == "కర్ణాటక" || mystatetype == "Karnataka") {
          final GetDistrictMainForHospitals user =
              await apiService.getdistrictslistbystate("8");

          if (user.getdistricts.isNotEmpty) {
            districtlistmain = user.getdistricts;
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else if (mystatetype == "తెలంగాణ" || mystatetype == "Telangana") {
          final GetDistrictMainForHospitals user =
              await apiService.getdistrictslistbystate("7");

          if (user.getdistricts.isNotEmpty) {
            districtlistmain = user.getdistricts;
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else if (mystatetype == "తమిళనాడు" || mystatetype == "Tamil Nadu") {
          final GetDistrictMainForHospitals user =
              await apiService.getdistrictslistbystate("9");

          if (user.getdistricts.isNotEmpty) {
            districtlistmain = user.getdistricts;
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }*/ /*



      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
*/
  void GetMithraContactNumber(String HospitalId) {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        final HospitalContactNumber user =
            await apiService.GetMithracontactNumber(HospitalId);

        if (user.message != null && user.message != "") {
          Fluttertoast.showToast(
              msg: user.message!, toastLength: Toast.LENGTH_SHORT);
        } else {
          // launch(('tel:{9482510560}'));
          launch(("tel:  " + user.mobileNo!));
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  Widget buildSearchSpecialities(String selspecialityval) {
    final onTap = () async {
      final getspecialitiesreturnedval = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => SpecialityPage(specialitieslistmain)),
      );
      if (getspecialitiesreturnedval == null) return;
      setState(() {
        this.getspecialitiesreturnedval = getspecialitiesreturnedval;
        specialitiescodeval = getspecialitiesreturnedval == null
            ? null
            : getspecialitiesreturnedval.disMainId;
      });

      if (mandalcodecodeval != null) {
        DoAPICallwithOnlyMandal();
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");
      } else {
        DoAPICall();
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");
      }
    };

    return buildSpecialityPicker(
      child: getspecialitiesreturnedval == null
          ? buildListTile(title: selspecialityval, onTap: onTap)
          : buildListTile(
              title: specialitiescodeval == null
                  ? selspecialityval
                  : getspecialitiesreturnedval!.disMainName!,
              onTap: onTap,
            ),
    );
  }

  Widget buildSpecialityPicker({
    required Widget child,
  }) =>
      Container(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.000,
              right: MediaQuery.of(context).size.height * 0.000,
              top: MediaQuery.of(context).size.height * 0.000,
              bottom: MediaQuery.of(context).size.height * 0.0),
          child: child);

  Widget buildListTile({
    required String title,
    required VoidCallback onTap,
    Widget? leading,
  }) {
    return ListTile(
      visualDensity: VisualDensity(horizontal: 0, vertical: -4),
      onTap: onTap,
      // leading: leading,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.black54,
          fontSize: MediaQuery.of(context).size.height * 0.022,
        ),
      ),
      trailing: Icon(Icons.arrow_drop_down, color: Colors.black),
    );
  }

  Widget buildSearchDistricts(String seldistrictval, String alertmsg) {
    print(mystatetype);
    final onTap = () async {
      if (mystatetype == "" || mystatetype == null) {
        final snackBar = SnackBar(
            content: Text(alertmsg), backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else {
        specialitiescodeval = null;
        final getdistrictsreturnedval = await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => HospitalSearchDistPage(districtlistmain)),
        );
        if (getdistrictsreturnedval == null) return;
        setState(() {
          this.getdistrictsreturnedval = getdistrictsreturnedval;
          districtcodecodeval = getdistrictsreturnedval == null
              ? null
              : getdistrictsreturnedval.locId;
        });

        DoAPICall();
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");
      }
    };

    return buildDistPicker(
      child: getdistrictsreturnedval == null
          ? buildListTile(title: seldistrictval, onTap: onTap)
          : buildListTile(
              title: districtcodecodeval == null
                  ? seldistrictval
                  : getdistrictsreturnedval!.locName!,
              onTap: onTap,
            ),
    );
  }

  Widget buildDistPicker({
    required Widget child,
  }) =>
      Container(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.000,
              right: MediaQuery.of(context).size.height * 0.000,
              top: MediaQuery.of(context).size.height * 0.000,
              bottom: MediaQuery.of(context).size.height * 0.0),
          child: child);

  Widget buildListTileForDist({
    required String title,
    required VoidCallback onTap,
    Widget? leading,
  }) {
    return ListTile(
      visualDensity: VisualDensity(horizontal: 0, vertical: -4),
      onTap: onTap,
      // leading: leading,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.black54,
          fontSize: MediaQuery.of(context).size.height * 0.022,
        ),
      ),
      trailing: Icon(Icons.arrow_drop_down, color: Colors.black),
    );
  }

  Widget buildSearchMandals(String selmandalval, String alertmsg) {
    print(alertmsg);
    final onTap = () async {
      if (districtcodecodeval == "" || districtcodecodeval == null) {
        final snackBar = SnackBar(
            content: Text(alertmsg), backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else if (mandallistmain == null) {
        final snackBar = SnackBar(
            content: Text("Mandals are not availble for this District"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      } else {
        specialitiescodeval = null;
        final getmandalsreturnedval = await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => HospitalSearchMandalPage(mandallistmain)),
        );
        if (getmandalsreturnedval == null) return;
        setState(() {
          this.getmandalsreturnedval = getmandalsreturnedval;
          print(getmandalsreturnedval.lgdCode);
          mandalcodecodeval = getmandalsreturnedval == null
              ? null
              : getmandalsreturnedval.lgdCode;
        });

        if (mandalcodecodeval != null) {
          DoAPICallwithOnlyMandal();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
        } else {
          Fluttertoast.showToast(
              msg: "LGP Code is null", toastLength: Toast.LENGTH_SHORT);
        }
      }
    };

    return buildMandalPicker(
      child: getmandalsreturnedval == null
          ? buildListTile(title: selmandalval, onTap: onTap)
          : buildListTile(
              title: mandalcodecodeval == null
                  ? selmandalval
                  : getmandalsreturnedval!.mandalName!,
              onTap: onTap,
            ),
    );
  }

  Widget buildMandalPicker({
    required Widget child,
  }) =>
      Container(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.000,
              right: MediaQuery.of(context).size.height * 0.000,
              top: MediaQuery.of(context).size.height * 0.000,
              bottom: MediaQuery.of(context).size.height * 0.0),
          child: child);

  Widget buildListTileForMandal({
    required String title,
    required VoidCallback onTap,
    Widget? leading,
  }) {
    return ListTile(
      visualDensity: VisualDensity(horizontal: 0, vertical: -4),
      onTap: onTap,
      // leading: leading,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.black54,
          fontSize: MediaQuery.of(context).size.height * 0.022,
        ),
      ),
      trailing: Icon(Icons.arrow_drop_down, color: Colors.black),
    );
  }

  void DoAPICallforStatedetails() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getStatelist();

        try {
          if (user.gethospitalcountrylist.isEmpty) {
            setState(() {
              counrtylistmain = user.gethospitalcountrylist;
            });
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage != null) {
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          counrtylistmain = user.gethospitalcountrylist;
        });
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforSpecialitiesdetails() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      progressDialog?.showMaterial(
          title: "Loading States", message: "Please wait");

      if (intenet != null && intenet) {
        var user = await apiService.getSpecialitylist();

        try {
          if (user.getspecialities.isEmpty) {
            specialitieslistmain = user.getspecialities;
            setState(() {
              for (int i = 0; i < user.getspecialities.length; i++) {
                getspecialities = specialitieslistmain[i];
              }
            });
            progressDialog?.dismiss();
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage != null) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          progressDialog?.dismiss();
        }

        specialitieslistmain = user.getspecialities;
        setState(() {
          for (int i = 0; i < user.getspecialities.length; i++) {
            getspecialities = specialitieslistmain[i];
          }
        });

        progressDialog?.dismiss();
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforMandaldetails(String districtId) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getMandallist(districtId);

        try {
          if (user.gemandallistmain.isEmpty) {
            setState(() {
              mandallistmain = user.gemandallistmain;
            });
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage != null) {
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          mandallistmain = user.gemandallistmain;
        });
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
