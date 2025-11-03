import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:fluttertoast/fluttertoast.dart';

class ContactUsScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _ContactUsScreenState createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  int _selectedIndex = 3;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  static const IconData brightness_1_rounded =
      IconData(0xf5e1, fontFamily: 'MaterialIcons');

  @override
  void initState() {
    super.initState();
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

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          bottomOpacity: 0.0,
          elevation: 0.0,
          title: Text(
            delegate!.ContactUs,

            // Text("Contact Us",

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

          actions: <Widget>[
            /* Chip(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(
                  topRight: Radius.circular(MediaQuery.of(context).size.height * 0.008),
                  topLeft: Radius.circular(MediaQuery.of(context).size.height * 0.008),
                  bottomLeft: Radius.circular(MediaQuery.of(context).size.height * 0.008),
                  bottomRight: Radius.circular(MediaQuery.of(context).size.height * 0.008))
              ),
              label: Text('Blood Banks'),
              avatar: Icon(
                Icons.bloodtype,
                color: Colors.red,
              ),
              backgroundColor: Colors.white,
              side:  const BorderSide(color: Colors.red, width: 0.0),
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            ),*/
          ]),
      body: Material(
        child: Container(
          color: Colors.blue,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
                topLeft:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
              ),
              color: Colors.white,
            ),
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.010,
                right: MediaQuery.of(context).size.height * 0.010,
                top: MediaQuery.of(context).size.height * 0.010,
                bottom: MediaQuery.of(context).size.height * 0.0),
            // color: Colors.white,
            child: ListView(children: <Widget>[
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Color(0xFFEFF7FF),
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*  decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/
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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Dr NTR Vaidya Seva Trust",
                                          style: TextStyle(
                                              color: Color(0xFF2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                      ]),
                                ),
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
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text("Govt of Andhra Pradesh,",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                                Text(
                                                    "Door No.-241.MGM Capital Building,",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                                Text(
                                                    "Near NRI Junction, Beside Little Village Restaurant,",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.018),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                                Text(
                                                    "Chinnakakani, Mangalagiri, Guntur Dist",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                                Text("Pin-522503",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    openMap(
                                        16.412774612009496, 80.56109759978746);
                                  },
                                  child: Container(
                                    width: MediaQuery.of(context).size.height *
                                        0.238,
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
                                        0.045,
                                    // color:Colors.green[100],
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.0),
                                    margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.max,
                                        children: <Widget>[
                                          IconButton(
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00),
                                              icon: Icon(
                                                Icons.directions,
                                                color: Colors.green,
                                                size: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.038,
                                              ),
                                              onPressed: () async {}),
                                          Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.00,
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
                                                    0.00),
                                            child: Text(
                                              "Get Directions",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xff2169B2),
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.left,
                                            ),
                                          ),

                                          /* Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context).size.height * 0.005,
                                                  right: MediaQuery.of(context).size.height * 0.005,
                                                  top: MediaQuery.of(context).size.height * 0.00,
                                                  bottom: MediaQuery.of(context).size.height * 0.00),
                                              child:
                                              Text(
                                                delegate!.OnlySpecialities,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color:  Color(0xff2169B2),
                                                  fontSize: MediaQuery.of(context).size.height * 0.022,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.left,
                                              ),
                                            ),

                                          ],
                                        )*/
                                        ]),
                                  ),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Colors.white,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /* decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/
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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Telephonic Intimation ID (TID)",
                                          style: TextStyle(
                                              color: Color(0xff2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                        Text(
                                          "Under Dr NTR Vaidya Seva/Aarogya Raksha/AASARA",
                                          style: TextStyle(
                                              color: Color(0xff445063),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ]),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.0),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 6,
                                          child: Column(children: <Widget>[
                                            Container(
                                              // color:Colors.green[100],
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.0,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: <Widget>[
                                                    Icon(brightness_1_rounded,
                                                        color:
                                                            Color(0xff5C6B81),
                                                        size: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                    // SizedBox(width: width * 0.02), // give it width
                                                    Column(
                                                      children: <Widget>[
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
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002),
                                                          child: Text(
                                                            "08632341611",
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: Color(
                                                                  0xff5C6B81),
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            textAlign:
                                                                TextAlign.left,
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ]),
                                            ),
                                          ]),
                                        ),
                                        Expanded(
                                          flex: 10,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  // color:Colors.green[100],
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Icon(
                                                            brightness_1_rounded,
                                                            color: Color(
                                                                0xff5C6B81),
                                                            size: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.010),
                                                        // SizedBox(width: width * 0.02), // give it width
                                                        Column(
                                                          children: <Widget>[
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
                                                                  top: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002,
                                                                  bottom: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002),
                                                              child: Text(
                                                                "08632341655",
                                                                style:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Color(
                                                                      0xff5C6B81),
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.018,
                                                                ),
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.0),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 6,
                                          child: Column(children: <Widget>[
                                            Container(
                                              // color:Colors.green[100],
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.0,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: <Widget>[
                                                    Icon(brightness_1_rounded,
                                                        color:
                                                            Color(0xff5C6B81),
                                                        size: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                    // SizedBox(width: width * 0.02), // give it width
                                                    Column(
                                                      children: <Widget>[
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
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002),
                                                          child: Text(
                                                            "08632341622",
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: Color(
                                                                  0xff5C6B81),
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            textAlign:
                                                                TextAlign.left,
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ]),
                                            ),
                                          ]),
                                        ),
                                        Expanded(
                                          flex: 10,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  // color:Colors.green[100],
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Icon(
                                                            brightness_1_rounded,
                                                            color: Color(
                                                                0xff5C6B81),
                                                            size: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.010),
                                                        // SizedBox(width: width * 0.02), // give it width
                                                        Column(
                                                          children: <Widget>[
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
                                                                  top: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002,
                                                                  bottom: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002),
                                                              child: Text(
                                                                "9281072753",
                                                                style:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Color(
                                                                      0xff5C6B81),
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.018,
                                                                ),
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          flex: 6,
                                          child: Column(children: <Widget>[
                                            Container(
                                              // color:Colors.green[100],
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.0,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: <Widget>[
                                                    Icon(brightness_1_rounded,
                                                        color:
                                                            Color(0xff5C6B81),
                                                        size: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                    // SizedBox(width: width * 0.02), // give it width
                                                    Column(
                                                      children: <Widget>[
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
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002),
                                                          child: Text(
                                                            "08632341633",
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: Color(
                                                                  0xff5C6B81),
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            textAlign:
                                                                TextAlign.left,
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ]),
                                            ),
                                          ]),
                                        ),
                                        Expanded(
                                          flex: 10,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  // color:Colors.green[100],
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Icon(
                                                            brightness_1_rounded,
                                                            color: Color(
                                                                0xff5C6B81),
                                                            size: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.010),
                                                        // SizedBox(width: width * 0.02), // give it width
                                                        Column(
                                                          children: <Widget>[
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
                                                                  top: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002,
                                                                  bottom: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002),
                                                              child: Text(
                                                                " 9281072754",
                                                                style:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Color(
                                                                      0xff5C6B81),
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.018,
                                                                ),
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          flex: 6,
                                          child: Column(children: <Widget>[
                                            Container(
                                              // color:Colors.green[100],
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.0,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.005),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: <Widget>[
                                                    Icon(brightness_1_rounded,
                                                        color:
                                                            Color(0xff5C6B81),
                                                        size: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                    // SizedBox(width: width * 0.02), // give it width
                                                    Column(
                                                      children: <Widget>[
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
                                                              top: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002,
                                                              bottom: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.002),
                                                          child: Text(
                                                            "08632341644",
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: Color(
                                                                  0xff5C6B81),
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            textAlign:
                                                                TextAlign.left,
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ]),
                                            ),
                                          ]),
                                        ),
                                        Expanded(
                                          flex: 10,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  // color:Colors.green[100],
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.015,
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005),
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Icon(
                                                            brightness_1_rounded,
                                                            color: Color(
                                                                0xff5C6B81),
                                                            size: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.010),
                                                        // SizedBox(width: width * 0.02), // give it width
                                                        Column(
                                                          children: <Widget>[
                                                            Container(
                                                              padding: EdgeInsets.only(
                                                                  left: MediaQuery.of(context)
                                                                          .size
                                                                          .height *
                                                                      0.005,
                                                                  right: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.00,
                                                                  top: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002,
                                                                  bottom: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.002),
                                                              child: Text(
                                                                "104 - Helpline / Grievances",
                                                                style:
                                                                    TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Color(
                                                                      0xffCB0000),
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.016,
                                                                ),
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ]),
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
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Colors.white,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/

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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Any Grievances",
                                          style: TextStyle(
                                              color: Color(0xFF2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                        Text(
                                          "Under Dr NTR Vaidya Seva/Aarogya Raksha/AASARA",
                                          style: TextStyle(
                                              color: Color(0xFF445063),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.mail,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    // "ap_grievance@ysraarogyasri.ap.gov.in",
                                                    "ap_grievance@drntrvaidyaseva.ap.gov.in",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF5C6B81),
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.call,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    "104 - Helpline / Grievances",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFFCB0000),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Colors.white,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/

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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Health Cards & Grievances ",
                                          style: TextStyle(
                                              color: Color(0xFF2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                        Text(
                                          "Issues under EHS & WJHS",
                                          style: TextStyle(
                                              color: Color(0xFF445063),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.mail,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    // "ap_ehf@ysraarogyasri.ap.gov.in",
                                                    "ap_ehf@drntrvaidyaseva.ap.gov.in",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF5C6B81),
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.call,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    "104 - Helpline / Grievances",
                                                    // "18004251818",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFFCB0000),
                                                        // color: Color(0xFF5C6B81),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Colors.white,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/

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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Medical Reimbursement",
                                          style: TextStyle(
                                              color: Color(0xFF2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                        Text(
                                          "Status & Issues",
                                          style: TextStyle(
                                              color: Color(0xFF445063),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.mail,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    // "ap_mr@ysraarogyasri.ap.gov.in",
                                                    "ap_mr@drntrvaidyaseva.ap.gov.in",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF5C6B81),
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.call,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    "104 - Helpline / Grievances",
                                                    // "9281072742",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFFCB0000),
                                                        // color: Color(0xFF5C6B81),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
              Card(
                color: Colors.blueGrey[50],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.003,
                      right: MediaQuery.of(context).size.height * 0.003,
                      bottom: MediaQuery.of(context).size.height * 0.003,
                      top: MediaQuery.of(context).size.height * 0.003),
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
                          color: Colors.white,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.005),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.black26,
                            width: MediaQuery.of(context).size.height * 0.001,
                          ),
                        ),*/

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
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          "Contact CEO",
                                          style: TextStyle(
                                              color: Color(0xFF2169B2),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.025),
                                        ),
                                        Text(
                                          "CEO Peshi",
                                          style: TextStyle(
                                              color: Color(0xFF445063),
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.mail,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                    // "ceoap@ysraarogyasri.ap.gov.in",
                                                    "ceoap@drntrvaidyaseva.ap.gov.in",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF5C6B81),
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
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
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Icon(
                                            Icons.call,
                                            color: Color(0xFF2169B2),
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.038,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text("0863-2259861(Ext:414)",
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF5C6B81),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.020),
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ]),
          ),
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
                              image:
                                  AssetImage("assets/contactbottombardark.png"),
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
        /* Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("ContactUs"),
          ),
              (Route route) => false,
        );*/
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
