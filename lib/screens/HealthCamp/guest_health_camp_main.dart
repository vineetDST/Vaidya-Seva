import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/Alerts/customhospitalspecialitieslistalert.dart';
import 'package:ysraarogyasri_app/SearchInDropDown/HealthCampDists/healthcamp_dist.dart';
import 'package:ysraarogyasri_app/models/campdisplayfinallistmain.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/HealthCamp/healthcamp_details.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:flutter/services.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';

import 'package:fluttertoast/fluttertoast.dart';

class GuestHealthCampScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _GuestHealthCampScreenState createState() => _GuestHealthCampScreenState();
}

class _GuestHealthCampScreenState extends State<GuestHealthCampScreen> {
  int _selectedIndex = 0;
  TextEditingController? searchEditTextController;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  APIService apiService = new APIService();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  ExceptionHandle excep = new ExceptionHandle();
  CustomAlert customalertfortoken = new CustomAlert();
  ProgressDialog? progressDialog;
  String? ErrorMessage;
  String? myselecteddistrict;

  List<CampDisplayList> displayfinallistmain = [];
  List<CampDisplayList> displayfinallistmainaftersearch = [];
  CampDisplayList gethospitalsnew = new CampDisplayList();

  CampDisplayList displayfinallist = new CampDisplayList();

  CustomHospitalsSpecialitiesListAlert customalert =
      new CustomHospitalsSpecialitiesListAlert();
  GetSpecialities? getspecialities;

  ConnectivityService connectivityservice = new ConnectivityService();
  List<GetDistrictsForHealthCamp> districtslistmain = [];
  GetDistrictsForHealthCamp? getdistrictsreturnedval;
  String? districtcodecodeval = null;
  GetDistrictsForHealthCamp? getdistricts;

  @override
  void initState() {
    super.initState();
  }

  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        displayfinallist = displayfinallistmain[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if (displayfinallist.hospital!
            .toLowerCase()
            .contains(query.toLowerCase())) {
          setState(() {
            displayfinallistmainaftersearch.add(displayfinallistmain[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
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

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        bottomOpacity: 0.0,
        elevation: 0.0,
        title: Text(
          delegate!.healthcamps,

          // Text("Health Camp",

          overflow: TextOverflow.ellipsis,
        ),

        centerTitle: true,
        // leading: Icon(Icons.menu),
        // backgroundColor: Colors.redAccent,

        /*actions: <Widget>[
            IconButton(
                icon: SvgPicture.asset("assets/home2.svg",
                    width: MediaQuery.of(context).size.height * 0.040), onPressed: () => {

              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                builder: (BuildContext context) => NavigationHomeScreen("GuestHome"),), (Route route) => false,),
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
        child: FutureBuilder<dynamic>(
            future: apiService.getDistrictlist(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getdistricts.isEmpty) {
                    districtslistmain = snapshot.data.getdistricts;
                    for (int i = 0;
                        i < snapshot.data.getdistricts.length;
                        i++) {
                      getdistricts = districtslistmain[i];
                    }
                  }
                } catch (_) {
                  excep = snapshot.data;

                  if (excep.ErrorMessage != null) {
                    ErrorMessage = excep.ErrorMessage;
                    Fluttertoast.showToast(
                        msg: ErrorMessage ?? "null",
                        toastLength: Toast.LENGTH_SHORT);
                    /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
                    return Container();
                  } else {
                    customalertfortoken.showError(context);
                    return Container();
                  }
                }

                districtslistmain = snapshot.data.getdistricts;
                for (int i = 0; i < snapshot.data.getdistricts.length; i++) {
                  getdistricts = districtslistmain[i];
                }

                /*  return Material(
                  child: FutureBuilder<GetDistrictMain>(
                    future: apiService.getdistrictslist(),
                    builder: (context, snapshot) {

                      if (snapshot.hasData) {
                        districtlistmain = snapshot.data.getdistricts;
                        for (int i = 0;
                            i < snapshot.data.getdistricts.length;
                            i++) {
                          getdistricts = districtlistmain[i];
                        }*/

                // REPLACE COLUMN WITH LISTVIEW IF U NEED FULL SCREEN CROLL
                return ListView(
                  children: <Widget>[
                    Container(
                      color: Colors.blue,
                      child: Container(
                        height: SizeConfig.blockSizeVertical * 15,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                            topLeft: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                          ),
                        ),

                        /*decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/banner_dropdown.png"),
                              fit: BoxFit.cover)),*/
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            /*   Container(
                            height: SizeConfig.blockSizeVertical * 8,
                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.065,
                                right: MediaQuery.of(context).size.height * 0.065,
                                top: MediaQuery.of(context).size.height * 0.005,
                                bottom: MediaQuery.of(context).size.height * 0.010),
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
                              child:


                              Row(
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
                                          iconSize: MediaQuery.of(context).size.height * 0.040,
                                          icon: (null),
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                          ),
                                          hint:
                                          Text(delegate!.SelectDistrict, overflow: TextOverflow.ellipsis,),
                                          onChanged: (String? newValue) {
                                            */ /*    setState(() {
                                                      myselecteddistrict = newValue;
                                                    });
*/ /*

                                            setState(() {
                                              myselecteddistrict =
                                                  newValue;
                                              DoAPICall();
                                              progressDialog?.showMaterial(
                                                  title: "Loading Data",
                                                  message:
                                                  "Please wait");
                                              // print(myselecteddistrict);
                                            });

                                          },
                                          items: districtslistmain
                                              ?.map(
                                                  (getdistricts) {
                                                return new DropdownMenuItem(
                                                  child: new Text(
                                                    getdistricts
                                                        .locName !=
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
                          ),*/

                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.010),
                                color: Colors.blue,
                              ),
                              height: SizeConfig.blockSizeVertical * 11,
                              margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.020,
                                  right: MediaQuery.of(context).size.height *
                                      0.020,
                                  top: MediaQuery.of(context).size.height *
                                      0.015,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.015),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.025,
                                  right: MediaQuery.of(context).size.height *
                                      0.025,
                                  top: MediaQuery.of(context).size.height *
                                      0.025,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.025),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.height *
                                          0.010),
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
                                        0.005),
                                // color: Colors.white,
                                child: buildSearchDistricts(
                                    delegate!.SelectDistrict),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

/*
                    // For Search
                    Container(
                      padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.007, vertical: 0.0),
                      child: Card(
                        child: Container(
                          child: TextFormField(
                            autofocus: false,
                            controller: searchEditTextController,
                            inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]'))],
                            keyboardType: TextInputType.text,
                            onChanged: (value) {
                              setState(() {
                                filterSearchResults(value);
                              });
                            },
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                                  borderSide: BorderSide(color: Colors.grey)),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal:  MediaQuery.of(context).size.height * 0.022, vertical:  MediaQuery.of(context).size.height * 0.016),
                              hintText: "Search",
                              // border: InputBorder.none,
                              prefixIcon: IconButton(
                                  onPressed: () {}, icon: Icon(Icons.search)),
                            ),
                          ),
                        ),
                      ),
                    ),*/

                    Container(
                      child: ListView.builder(
                        physics: ScrollPhysics(),
                        // physics: const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: displayfinallistmainaftersearch.length,
                        itemBuilder: (BuildContext context, int index) {
                          for (int i = 0;
                              i < displayfinallistmainaftersearch.length;
                              i++) {
                            gethospitalsnew =
                                displayfinallistmainaftersearch[i];
                          }

                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.height * 0.006,
                                vertical: 0.0),
                            color: Colors.white,
                            child: GestureDetector(
                              onTap: () {},
                              child: Card(
                                color: Colors.white,
                                child:

                                    /* Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.00,
                                      right: MediaQuery.of(context).size.height * 0.00,
                                      bottom: MediaQuery.of(context).size.height * 0.00,
                                      top: MediaQuery.of(context).size.height * 0.00),
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[*/

                                    Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.010,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.010,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.0),
                                  width: double.infinity,
                                  // height: SizeConfig.blockSizeVertical * 15,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.005),
                                    color: Colors.white,
                                    border: Border.all(
                                      color: Colors.white60,
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.001,
                                    ),
                                  ),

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
                                                  flex: 2,
                                                  child:
                                                      Column(children: <Widget>[
                                                    Container(
                                                      margin: EdgeInsets.all(
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.009),
                                                      alignment:
                                                          AlignmentDirectional
                                                              .topCenter,
                                                      padding: EdgeInsets.all(
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.018),
                                                      // width: SizeConfig.blockSizeVertical * 16,
                                                      // height: SizeConfig.blockSizeVertical * 16,
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                            color: Color(
                                                                0xFFB7E2FF),
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                          ),
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.013),

                                                          /*  boxShadow: [
                                                                        BoxShadow(
                                                                          color:  Colors.blue,
                                                                          blurRadius: 10.0,
                                                                          // spreadRadius: 1,
                                                                        ),
                                                                      ],*/

                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .topCenter,
                                                              end: Alignment
                                                                  .bottomCenter,
                                                              colors: [
                                                                Colors.blue,
                                                                Colors.blue,
                                                              ])),
                                                      child: Hero(
                                                        tag:
                                                            displayfinallistmainaftersearch[
                                                                index],
                                                        child: SvgPicture.asset(
                                                          'assets/hospitalss.svg',
                                                          color: Colors.white,
                                                          height: SizeConfig
                                                                  .blockSizeHorizontal *
                                                              12,
                                                          width: SizeConfig
                                                                  .blockSizeHorizontal *
                                                              8,
                                                        ),
                                                      ),
                                                    ),
                                                  ]),
                                                ),
                                                Expanded(
                                                  flex: 7,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          gethospitalsnew
                                                                      .hospital !=
                                                                  null
                                                              ? displayfinallistmainaftersearch[
                                                                      index]
                                                                  .hospital!
                                                              : "Hospital Name",
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF445063),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.025),
                                                        ),
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                              right: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00),
                                                          // color: Colors.white,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: <Widget>[
                                                              Text(
                                                                gethospitalsnew
                                                                            .place !=
                                                                        null
                                                                    ? displayfinallistmainaftersearch[
                                                                            index]
                                                                        .place!
                                                                    : "DistrictPLace",
                                                                style: TextStyle(
                                                                    color: Color(
                                                                        0xFF5C6B81),
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.025),
                                                              ),
                                                              GestureDetector(
                                                                onTap:
                                                                    () async {
                                                                  String hospitalname = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .hospital!
                                                                      : "Hospital Name";
                                                                  String placename = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .place!
                                                                      : "Place";
                                                                  String venuename = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .venue!
                                                                      : "Venue";
                                                                  String Mandalname = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .mandal!
                                                                      : "Mandal";
                                                                  String dateval = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .healthCampDate!
                                                                      : "Date";
                                                                  String Specialitiesval = gethospitalsnew
                                                                              .hospital !=
                                                                          null
                                                                      ? displayfinallistmainaftersearch[
                                                                              index]
                                                                          .healthCampSpecality!
                                                                      : "Specialities";

                                                                  // Fluttertoast.showToast(msg: "Selected ${index}", toastLength: Toast.LENGTH_SHORT);

                                                                  Navigator.of(
                                                                          context)
                                                                      .push(
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (BuildContext
                                                                              context) {
                                                                        return HealthCampDetailsScreen(
                                                                            hospitalname,
                                                                            placename,
                                                                            venuename,
                                                                            Mandalname,
                                                                            dateval,
                                                                            Specialitiesval);
                                                                      },
                                                                    ),
                                                                  );
                                                                },
                                                                child:
                                                                    Container(
                                                                  margin:
                                                                      EdgeInsets
                                                                          .only(
                                                                    left: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.008,
                                                                    right: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.008,
                                                                  ),
                                                                  child: Chip(
                                                                    shape: RoundedRectangleBorder(
                                                                        borderRadius: BorderRadius.only(
                                                                            topRight: Radius.circular(MediaQuery.of(context).size.height *
                                                                                0.008),
                                                                            topLeft: Radius.circular(MediaQuery.of(context).size.height *
                                                                                0.008),
                                                                            bottomLeft: Radius.circular(MediaQuery.of(context).size.height *
                                                                                0.008),
                                                                            bottomRight:
                                                                                Radius.circular(MediaQuery.of(context).size.height * 0.008))),
                                                                    label: Text(
                                                                      'Details',
                                                                      style: TextStyle(
                                                                          color: Color(0xFF149019),
                                                                          // fontWeight: FontWeight.bold,
                                                                          fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                    ),

                                                                    /* avatar: Icon(
                                                                              Icons.bloodtype,
                                                                              color: Color(0xFF2169B2),
                                                                            ),*/

                                                                    backgroundColor:
                                                                        Color(
                                                                            0xFFEEFFEF),
                                                                    side: const BorderSide(
                                                                        color: Color(
                                                                            0xFF149019),
                                                                        width:
                                                                            0.0),
                                                                    labelPadding:
                                                                        EdgeInsets
                                                                            .only(
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.000,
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
                                                                          0.000,
                                                                    ),
                                                                    padding:
                                                                        EdgeInsets
                                                                            .only(
                                                                      bottom: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.000,
                                                                      left: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.00,
                                                                      right: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.000,
                                                                      top: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.000,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),

                                        /*  ]),
                                        ),*/
                                      ]),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }

              return Center(child: CircularProgressIndicator());
            }),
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
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHome"),
          ),
          (Route route) => false,
        );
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

  void DoAPICall() {
    displayfinallistmain.clear();
    displayfinallistmainaftersearch.clear();
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        //==========> Based On Both District and Speciality
        /* if (myselecteddistrict != null ) {
          var user = await apiService.CampHospitalsDetailslist(myselecteddistrict);*/

        if (districtcodecodeval != null) {
          var user =
              await apiService.CampHospitalsDetailslist(districtcodecodeval!);

          try {
            if (user.getdisplayfinallist.isEmpty) {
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
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();

              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            displayfinallistmain = user.getdisplayfinallist;
            //for search
            for (int i = 0; i < displayfinallistmain.length; i++) {
              setState(() {
                displayfinallistmainaftersearch.add(displayfinallistmain[i]);
              });
            }
          });
          progressDialog?.dismiss();

          /* Fluttertoast.showToast(
              msg: "Hospitals List Based on District",
              toastLength: Toast.LENGTH_SHORT);*/
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  Widget buildSearchDistricts(String selspecialityval) {
    final onTap = () async {
      final getdistrictsreturnedval = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => HealthCampDistPage(districtslistmain)),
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
    };

    return buildDistPicker(
      child: getdistrictsreturnedval == null
          ? buildListTile(title: selspecialityval, onTap: onTap)
          : buildListTile(
              title: districtcodecodeval == null
                  ? selspecialityval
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
}
