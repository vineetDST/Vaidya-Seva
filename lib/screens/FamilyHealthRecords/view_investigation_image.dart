import 'dart:convert';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/models/investigation_details_main.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class ViewInvestigationsImageScreen extends StatefulWidget {
  String investigationbase64image;
  ViewInvestigationsImageScreen(
      {Key? key, required this.investigationbase64image})
      : super(key: key);

  @override
  _ViewInvestigationsImageScreenState createState() =>
      _ViewInvestigationsImageScreenState();
}

class _ViewInvestigationsImageScreenState
    extends State<ViewInvestigationsImageScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ExceptionHandle excep = new ExceptionHandle();
  List<GetInvestigationDetails> getinvestigationdetailsmainlist = [];
  GetInvestigationDetails getinvestigationdetails =
      new GetInvestigationDetails();
  CustomAlert customalertfortoken = new CustomAlert();
  String? ErrorMessage;
  String useridValue = "";

  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    final prefuseridvalue = await UserSecureStorage.getUsername() ?? '';
    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = prefuseridvalue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title:
              // Text("View Investigations"),

              Text(delegate!.ViewInvestigations),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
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
      body: ListView(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.005,
                right: MediaQuery.of(context).size.height * 0.005,
                top: MediaQuery.of(context).size.height * 0.010,
                bottom: MediaQuery.of(context).size.height * 0.010),
            color: Colors.white,
            width: MediaQuery.of(context).size.height * 0.350,
            height: MediaQuery.of(context).size.height * 0.850,
            child: widget.investigationbase64image != null
                ? Image.memory(base64.decode(widget.investigationbase64image))
                : Image.asset(
                    'assets/dark_placeholder.jpg',
                    fit: BoxFit.cover,
                  ),
          ),
        ],
      ),
    );
  }
}
