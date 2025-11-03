import 'package:ysraarogyasri_app/MyWidgets/MyWebView.dart';
import 'package:ysraarogyasri_app/MyWidgets/SchemeCoverageListItem.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:fluttertoast/fluttertoast.dart';

class GuestSchemeBenefitsScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _GuestSchemeBenefitsScreenState createState() =>
      _GuestSchemeBenefitsScreenState();
}

class _GuestSchemeBenefitsScreenState extends State<GuestSchemeBenefitsScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  List<Map<dynamic, dynamic>>? list_faqs;
  final ScrollController _scrollController =
      ScrollController(initialScrollOffset: 50.0);

  @override
  void initState() {
    super.initState();

    list_faqs = [];
    for (var k = 1; k <= 1; k++) {
      Map map = Map();
      map.putIfAbsent(getTitle(k), () => getDescription(k));
      list_faqs?.add(map);
    }

    list_faqs?.map((s) {}).map((list) => list);
  }

  Container _buildBullet() {
    return Container(
      decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(width: 1, color: Colors.black54)),
      // color: Colors.black,
      height: MediaQuery.of(context).size.height * 0.008,
      width: MediaQuery.of(context).size.height * 0.008,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.0,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.005,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
    );
  }

  Container _buildsubBullet() {
    return Container(
      decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(width: 1, color: Colors.black54)),
      // color: Colors.black,
      height: MediaQuery.of(context).size.height * 0.008,
      width: MediaQuery.of(context).size.height * 0.008,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.0,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.015,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
    );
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
        bottomOpacity: 0.0,
        elevation: 0.0,
        title: Text(
          delegate!.SchemeCoverage,

          // Text("Scheme Coverage",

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
          color: Colors.blue,
          child: Container(
            padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.005,
              right: MediaQuery.of(context).size.height * 0.005,
              bottom: MediaQuery.of(context).size.height * 0.00,
              top: MediaQuery.of(context).size.height * 0.012,
            ),
            margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.00,
              right: MediaQuery.of(context).size.height * 0.00,
              bottom: MediaQuery.of(context).size.height * 0.00,
              top: MediaQuery.of(context).size.height * 0.0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
                topLeft:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
              ),
              color: Colors.white,
            ),
            child: Scrollbar(
              // isAlwaysShown: true,
              //   thumbVisibility: true,
              controller: _scrollController,
              child: ListView(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.00,
                  right: MediaQuery.of(context).size.height * 0.00,
                  bottom: MediaQuery.of(context).size.height * 0.020,
                  top: MediaQuery.of(context).size.height * 0.00,
                ),
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.010,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.015,
                    ),
                    child: Text(
                      "OBJECTIVE",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.026,
                          color: Color(0xff445063),
                          fontWeight: FontWeight.bold),
                      // textAlign: TextAlign.center,
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "To provide free quality hospital care and equity of access to BPL families by purchase of quality medical services from identified network of health care providers through a self-funded reimbursement mechanism (serviced by Trust).",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "To provide financial security against the catastrophic health expenditures.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "To strengthen the Government Hospitals through demand side financing.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "To provide universal coverage of health for both urban and rural poor of the State of Andhra Pradesh.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Geometry

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.010,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.025,
                    ),
                    child: Text(
                      "Geometry Of Health Insurance Coverage",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.02,
                          color: Color(0xff445063),
                          fontWeight: FontWeight.bold),
                      // textAlign: TextAlign.center,
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "Population coverage (Breadth of Universal Health coverage) The beneficiaries of the scheme are the members of Below Poverty Line (BPL) families as enumerated and photographed in White Ration Card linked with Adhar card and available in Civil Supplies Department database.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "Financial coverage (Height of Universal Health coverage) The scheme shall provide coverage for the services to the beneficiaries up to Rs.25 lakh per family per annum on floater basis. There shall be no co-payment under this scheme.",

                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "Benefit Coverage (Depth of Universal Health coverage)",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontWeight: FontWeight.bold,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.045,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        // _buildsubBullet(),

                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.all(0),
                                overlayColor: Colors.white,
                              ),
                              onPressed: () {},
                              child: RichText(
                                textAlign: TextAlign.start,
                                text: TextSpan(
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.merge(
                                        TextStyle(
                                            color:
                                                Theme.of(context).primaryColor),
                                      ),
                                  children: [
                                    TextSpan(
                                        text: 'Out-Patient:',
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                    TextSpan(
                                        text:
                                            "The scheme is designed in such a way that the benefit in the primary care is addressed through free screening and outpatient consultation both in the health camps and in the network hospitals as part of scheme implementation.",
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.045,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        // _buildsubBullet(),

                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.all(0),
                                overlayColor: Colors.white,
                              ),
                              onPressed: () {},
                              child: RichText(
                                textAlign: TextAlign.start,
                                text: TextSpan(
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.merge(
                                        TextStyle(
                                            color:
                                                Theme.of(context).primaryColor),
                                      ),
                                  children: [
                                    TextSpan(
                                        text: 'In-Patient:',
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                    TextSpan(
                                        text:
                                            "The scheme shall provide coverage for the 3257 Listed Therapies for identified diseases in the 31 categories  Are listed in ",
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.045,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // _buildBullet(),
                        // _buildsubBullet(),

                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.all(0),
                                overlayColor: Colors.white,
                              ),
                              onPressed: () async {
                                /*const url =
                                    'https://www.ysraarogyasri.ap.gov.in/';
                                if (await canLaunch(url)) {
                                  await launch(url);
                                } else {
                                  throw 'Could not launch $url';
                                }*/

                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => WebViewContainer(
                                            Name: "About",
                                            weburl:
                                                "www.drntrvaidyaseva.ap.gov.in")));
                              },
                              child: RichText(
                                textAlign: TextAlign.start,
                                text: TextSpan(
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.merge(
                                        TextStyle(
                                            color:
                                                Theme.of(context).primaryColor),
                                      ),
                                  children: [
                                    TextSpan(
                                        text: 'WebSite:  ',
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                    TextSpan(
                                        text:
                                            "www.drntrvaidyaseva.ap.gov.in                                    ",
                                        style: TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                            color: Colors.blue,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Package Includes

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.010,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.025,
                    ),
                    child: Text(
                      "Package includes the following services : ",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.02,
                          color: Color(0xff445063),
                          fontWeight: FontWeight.bold),
                      // textAlign: TextAlign.center,
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "End-to-end cashless service offered through a NWH from the time of reporting of a patient till ten days post discharge medication, including complications if any up to thirty (30) days post-discharge, for those patients who undergo a listed therapy(ies).",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "Free OP evaluation of patients for listed therapies who may not undergo treatment for listed therapies.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "All the pre-existing cases under listed therapies are covered under the scheme.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.02,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              "Food and Transportation.",
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // For Expandable List Views
                  // for(int index = 0; index < list_faqs.length; index++)
                  for (final map in list_faqs!)
                    for (final keys in map.keys)
                      for (final values in map.values)
                        ListItem(keys, values, list_faqs!.length),
                ],
              ),
            ),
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

  String? getTitle(int title) {
    switch (title) {
      case 1:
        return "Procedures Categories Coverage under the Scheme";
      case 2:
        return "Benifits";

      case 3:
        return "Q. Who are the beneficiaries under the scheme ?";
      case 4:
        return "Q. What are the ailments identified for which I can get treatment under Dr NTR Vaidya Seva Scheme ?";

      case 5:
        return "Q. How to know that I am suffering from these diseases?";
      case 6:
        return "Q. What about coverage for other diseases?";

      case 7:
        return "Q. What will be the role of Government hospitals?";
      case 8:
        return "Q. Who is implementing the programme?";

      case 9:
        return "Q. Who is paying the premium?";
      case 10:
        return "Q. Is there any enrollment to be done to avail the benefits?";

      case 11:
        return "Q. Can all the Hospitals in the state provide treatment under the scheme?";
      case 12:
        return "Q. Is there any person who will help me in the hospitals?";

      case 13:
        return "Q. How Can I recognize Vaidya Mithra?";
      case 14:
        return "Q. What are the other services provided by Vaidya Mithra?";

      case 15:
        return "Q. How can I avail the benefits under the scheme?";
    }
  }

  String? getDescription(int title) {
    switch (title) {
      case 1:
        return "test";
      case 2:
        return "";

      case 3:
        return "All the UHID families identified by UHID issued by Civil Supplies Department are eligible. All the people whose photo and name appear on Health Card / UHID card and suffering from identified diseases are eligible for availing treatment under the scheme.";

      case 4:
        return "Serious diseases affecting Heart, Kidney, Cancer, Brain, Burns and accident cases etc., are covered under the scheme. A total of 2434 Surgeries / Therapies in 30 systems are covered under the Dr NTR Vaidya Seva Scheme. The list of these Surgeries / Therapies is available with PHC Doctors and Network Hospitals.";

      case 5:
        return "The common symptoms are enlisted in the Brochure on Dr NTR Vaidya Seva provided to all the UHID families. You may approach any of the PHC or Government Hospital near to you to know about your disease. You may contact Vaidya Mithra at these hospitals for facilitation. You may also approach a Health Camp conducted by the Network Hospital. The 24 hour call centre with toll free number 104 also will guide you in this regard.";

      case 6:
        return "The existing Government Medical Infrastructure from PHC, CHC, Area Hospital, District Hospital and Specialty Hospitals can effectively provide free Treatment for other diseases.";

      case 7:
        return "Government Hospitals will continue to play a vital role in delivering free health care in other sectors such as Preventive Medicine, Primary health care, Secondary Health Care and tertiary care for the disease other than those in Dr NTR Vaidya Seva. They can also get empanelled to treat Dr NTR Vaidya Seva Cases wherever facilities are available and can plough back money from the scheme for their development. The PHC's and Area Hospital also act as referral points for the patients.";

      case 8:
        return "State Government through Dr NTR Vaidya Seva Trust is implementing the Programme.";

      case 9:
        return "The entire premium is paid by the Government of AP on behalf of the UHID families";
      case 10:
        return "No. There is no separate enrollment, all the UHID families holding valid UHID are automatically covered from the day of implementation of the scheme.";

      case 11:
        return "Cashless treatment under the scheme is provided to beneficiary in a Network Hospital. Trust after due verification of Infrastructure will empanel the hospital as a Network Hospital under the scheme. This is done to ensure quality treatment for the patient. The list of network hospitals with the specialties is available with Vaidya Mithra. You can also avail this information by calling toll free number 104.";

      case 12:
        return "Yes. A facilitator called Vaidya Mithra will be available in all these hospitals to register, facilitate the treatment and guide you for all the services. Vaidya Mithras are also available in PHC / CHC / Area Hospital / District Hospital and other government hospitals and in the Health camps to facilitate examination, screening and referral. Vaidya Mithras are also placed at network hospital to guide and facilitate cashless treatment in the network hospital.";

      case 13:
        return "Vaidya Mithras are provided with uniform apron for easy identification and placed at Dr NTR Vaidya Seva kiosk, a special help desk situated at reception in the hospital. The Vaidya Mithras in PHC / CHC will be available in the PHC / CHC during OP hours.";

      case 14:
        return "He / She receives you in the network hospital, counsels you, verifies your health card, takes the digital photograph of you, facilitates you for consultation with doctor and admission in the hospital. Facilitates the hospital to send proper pre-authorization for your surgery / treatment. He works in coordination with MEDCO for the above services. Vaidya Mithra will also counsel and follow-up the patient on the need of follow-up and available package for the same at the time of discharge.";

      case 15:
        return "You can avail the benefits of the scheme by approaching any PHC / CHC / Area Hospital / District Hospital or any of the government hospitals nearer to you or any health camp being conducted near your village with the UHID / Health Card and medical reports if any. You can also approach the any of the network hospital directly in case of Emergency.";
    }
  }
}
