import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fluttertoast/fluttertoast.dart';

class HospitalSpecialities extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _HospitalSpecialitiesState createState() => _HospitalSpecialitiesState();
}

class _HospitalSpecialitiesState extends State<HospitalSpecialities> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  String? ErrorMessage;
  List FamilyTypeList = ["Self", "Family Member"];
  String? Relationshipselectedvalue;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      // backgroundColor : Colors.black12,
      insetPadding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
      child: Scrollbar(
        child: SingleChildScrollView(
          // physics: ScrollPhysics(),
          physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
          child: Container(
            // height:MediaQuery.of(context).size.height * 0.090 ,
            width: double.infinity,
            alignment: Alignment.center,
            margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.0,
              top: MediaQuery.of(context).size.height * 0.00,
              bottom: MediaQuery.of(context).size.height * 0.00,
              right: MediaQuery.of(context).size.height * 0.0,
            ),
            padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.height * 0.005),
              color: Colors.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.040,
                          bottom: MediaQuery.of(context).size.height * 0.0,
                          right: MediaQuery.of(context).size.height * 0.010,
                          left: MediaQuery.of(context).size.height * 0.020,
                        ),
                        child: Text(
                          "Attach Documents",
                          style: TextStyle(
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.037,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.0,
                          right: MediaQuery.of(context).size.height * 0.010,
                          left: MediaQuery.of(context).size.height * 0.00,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pop('dialog');
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(120.0),
                            child: SvgPicture.asset(
                                "assets/noun_gg_2305781.svg",
                                width:
                                    MediaQuery.of(context).size.height * 0.040),
                          ),
                        ),
                      ),
                    ]),

                Container(
                  margin:
                      EdgeInsets.all(MediaQuery.of(context).size.height * 0.00),
                  child: Card(
                    elevation: MediaQuery.of(context).size.height * 0.00,
                    margin: EdgeInsets.all(
                        MediaQuery.of(context).size.height * 0.00),
                    color: Colors.white,
                    // color: Colors.green[500],
                    // color: Colors.blueGrey[50],
                    // color:    [Colors.green[400]!, Colors.green[300]],
                    child: Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.003,
                          bottom: MediaQuery.of(context).size.height * 0.003,
                          top: MediaQuery.of(context).size.height * 0.025),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top: MediaQuery.of(context).size.height *
                                      0.005,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Appendix",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Photo of the Patient",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Declaration Form",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xfffdad3f),
                                                                Color(
                                                                    0xfffdad3f),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Uploaded",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Emergency Certificate",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "HCO Letter",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Referral Hospital",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xfffdad3f),
                                                                Color(
                                                                    0xfffdad3f),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Uploaded",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Discharge Summary",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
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
                                  left: MediaQuery.of(context).size.height *
                                      0.005,
                                  right: MediaQuery.of(context).size.height *
                                      0.005,
                                  top:
                                      MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.005),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                              0.005),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Expanded(
                                              flex: 3,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.005,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                      child: Text(
                                                        "Consolidated Form",
                                                        style: TextStyle(
                                                            // color: Colors.blue[600],
                                                            color: Color(
                                                                0xff333333),
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.026),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.160,
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.055,
                                                      margin: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.020,
                                                          right:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003,
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.003),
                                                      decoration: BoxDecoration(
                                                          borderRadius: BorderRadius
                                                              .circular(MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.015),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Color(
                                                                    0xff025877),
                                                                Color(
                                                                    0xff025877),
                                                              ])),
                                                      alignment:
                                                          Alignment.center,
                                                      child: TextButton(
                                                        onPressed: () async {
                                                          setState(() {});
                                                        },
                                                        child: Text("Upload",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.026)),
                                                      ),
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

                // DottedSeperatorView(),

                Container(
                    margin: EdgeInsets.symmetric(
                        vertical: MediaQuery.of(context).size.height * 0.010,
                        horizontal: MediaQuery.of(context).size.height * 0.020),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(left: 0.0),
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Container(
                            width: MediaQuery.of(context).size.height * 0.160,
                            margin: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.020,
                                right:
                                    MediaQuery.of(context).size.height * 0.020,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.003,
                                top:
                                    MediaQuery.of(context).size.height * 0.003),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.028),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    stops: [0.5, 0.9],
                                    colors: [Colors.grey, Colors.grey])),
                            alignment: Alignment.center,
                            padding: const EdgeInsets.only(left: 0.0),
                            // height:
                            // MediaQuery.of(context).size.height * 0.070,
                            child: TextButton(
                              onPressed: () async {
                                Navigator.of(context, rootNavigator: true)
                                    .pop('dialog');
                                // validateentriesatsubmit();
                              },
                              child: Text("Save",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.026)),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.height * 0.160,
                            margin: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.020,
                                right:
                                    MediaQuery.of(context).size.height * 0.00,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.003,
                                top:
                                    MediaQuery.of(context).size.height * 0.003),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.028),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    stops: [0.5, 0.9],
                                    colors: [Colors.blue, Colors.blue])),
                            alignment: Alignment.center,
                            child: TextButton(
                              onPressed: () async {
                                setState(() {});
                              },
                              child: Text("Submit",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.026)),
                            ),
                          ),
                        ])),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
