import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/models/getboardtrusees.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';

class BoardOfTrusttesScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _BoardOfTrusttesScreenState createState() => _BoardOfTrusttesScreenState();
}

class _BoardOfTrusttesScreenState extends State<BoardOfTrusttesScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    SizeConfig().init(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          delegate!.BoardOfTrustees,

          // Text("Board Of Trustees (Trust)",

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
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.001,
              vertical: 0.0),
          color: Colors.white,
          child: ListView(children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.015,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.015,
                          bottom: MediaQuery.of(context).size.height * 0.0),
                      width: double.infinity,
                      // height: SizeConfig.blockSizeVertical * 15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.height * 0.005),
                        color: Color(0xffECF6FF),
                        border: Border.all(
                          color: Colors.black26,
                          width: MediaQuery.of(context).size.height * 0.001,
                        ),
                      ),
                      margin: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.005),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(
                                  left:
                                      MediaQuery.of(context).size.height * 0.00,
                                  right: 0,
                                  top: MediaQuery.of(context).size.height * 0.0,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.010),
                              child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 2,
                                      child: Column(children: <Widget>[
                                        Container(
                                          margin: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00),
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.090,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.098,
                                          decoration: BoxDecoration(
                                              image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/apcm.jpg"),
                                                  fit: BoxFit.cover)),
                                        ),
                                        /* ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        120.0),
                                                child: new Image.asset(
                                                    'assets/thumb.png',
                                                    fit: BoxFit.fill)),*/
                                      ]),
                                    ),
                                    Expanded(
                                      flex: 7,
                                      child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                              child: Text(
                                                "CHAIRMAN",
                                                style: TextStyle(
                                                    color: Color(0xff2169B2),
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.025),
                                              ),
                                            ),
                                            Text(
                                              "Sri. Nara Chandrababu Naidu",
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            Text(
                                              "Honourable Chief Minister, Govt of AP.",
                                              style: TextStyle(
                                                  color: Color(0xff5C6B81),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.02),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ),
                          ]),
                    ),
                  ]),
            ),

            // Vice Chairman
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.00,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.015,
                          bottom: MediaQuery.of(context).size.height * 0.0),
                      width: double.infinity,
                      // height: SizeConfig.blockSizeVertical * 15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.height * 0.005),
                        color: Color(0xffECF6FF),
                        border: Border.all(
                          color: Colors.black26,
                          width: MediaQuery.of(context).size.height * 0.001,
                        ),
                      ),
                      margin: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.005),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(
                                  left:
                                      MediaQuery.of(context).size.height * 0.00,
                                  right: 0,
                                  top: MediaQuery.of(context).size.height * 0.0,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.010),
                              child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 2,
                                      child: Column(children: <Widget>[
                                        Container(
                                          margin: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00),
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.090,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.098,
                                          decoration: BoxDecoration(
                                              image: DecorationImage(
                                                  image: AssetImage(
                                                      "assets/aphm.png"),
                                                  fit: BoxFit.cover)),
                                        ),
                                        /* ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        120.0),
                                                child: new Image.asset(
                                                    'assets/thumb.png',
                                                    fit: BoxFit.fill)),*/
                                      ]),
                                    ),
                                    Expanded(
                                      flex: 7,
                                      child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                              child: Text(
                                                "Vice Chairman I",
                                                style: TextStyle(
                                                    color: Color(0xff2169B2),
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.025),
                                              ),
                                            ),
                                            Text(
                                              "Sri. Satya Kumar Yadav",
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            Text(
                                              "Health; Family Welfare & Medical Education, Govt of AP.",
                                              style: TextStyle(
                                                  color: Color(0xff5C6B81),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.02),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ),
                          ]),
                    ),
                  ]),
            ),

            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Vice Chairman II",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                Text(
                                                  "Sri Movva Tirumala Krishna Babu, I.A.S",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),
                                                Text(
                                                  "Special secretary.,HM Dept, Govt. of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.02),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Executive Vice Chairman",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                Text(
                                                  "Sri Seethamraju Sudhakar",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),
                                                /*  Text("Principal Secretary to Govt., HM Dept, Govt. of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.02),
                                                ),*/
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Trustee",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                /*Text(
                                                  "Sri Shamsher Singh Rawat, I.A.S",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),*/
                                                /* Text(
                                                  "Principal Secretary to Govt, Finance Dept, Govt of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.02),
                                                ),*/
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Trustee",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                /*Text(
                                                  "Sri Gopal Krishna Dwivedi, I.A.S",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),*/
                                                /* Text(
                                                  "Principal Secretary to Rural Development Dept, Govt of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.02),
                                                ),*/
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.0),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Trustee",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                /* Text(
                                                  "Sri J Nivas, I.A.S",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),*/
                                                /*Text(
                                                  "Commissioner, Health Welfare, Govt of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.02),
                                                ),*/
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.0,
                  bottom: MediaQuery.of(context).size.height * 0.010),
              child: Card(
                color: Colors.blueGrey[50],
                child: Container(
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
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffECF6FF),
                            border: Border.all(
                              color: Colors.black26,
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),
                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 7,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00),
                                                  child: Text(
                                                    "Secretary of the Trust",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff2169B2),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                  ),
                                                ),
                                                Text(
                                                  // "Pattanshetti Ravi Subash I.A.S",
                                                  "Dinesh Kumar I.A.S",
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.025),
                                                ),
                                                Text(
                                                  "Chief Executive Officer, Dr NTR Vaidya Seva Trust, Govt of A.P.",
                                                  style: TextStyle(
                                                      color: Color(0xff5C6B81),
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.02),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
          ]),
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
