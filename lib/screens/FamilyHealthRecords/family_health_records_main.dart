import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/cardutilization_singlerecord_detail.dart';
import 'package:ysraarogyasri_app/models/family_detailslist_main.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/view_investigations.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class FamilyHealthRecordScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _FamilyHealthRecordScreenState createState() =>
      _FamilyHealthRecordScreenState();
}

class _FamilyHealthRecordScreenState extends State<FamilyHealthRecordScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  ExceptionHandle excep = new ExceptionHandle();
  ProgressDialog? progressDialog;
  String? myselectedfamilymember;
  String useridValue = "";

  List<GetFamilyDetails> getfamilydetailsmainlist = [];
  CustomAlert customalertfortoken = new CustomAlert();
  CardUtilizationRecordsDetails cardutilizationrecordsdetailsmain =
      new CardUtilizationRecordsDetails();
  List<UtilizationCaseDetails> utilizationCaseDetails = [];

  UtilizationCaseDetails utilizationCaseDetailsForcard =
      new UtilizationCaseDetails();

  GetFamilyDetails? getfamilydetailslist;
  String? ErrorMessage;
  String? userCardNum_Val;
  String? availableamountval;
  int? utilizedamountval;
  String utilizedamountvalstring = "NA";
  String? localelanselected;
  String? localeforfont;
  bool isExpand = false;
  Map<int, bool> state = {};
  int selected = -1;

  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    final prefcardnumbervalue =
        await UserSecureStorage.getUserCardNumval() ?? '';
    final prefuseridvalue = await UserSecureStorage.getUsername() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = prefuseridvalue;
      // userCardNum_Val = prefs.getString('userCardNum_Value') ?? '';
      userCardNum_Val = prefcardnumbervalue;

      DoAPICallforfullcarddetails(useridValue, userCardNum_Val!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    SizeConfig().init(context);
    localeforfont = Intl.getCurrentLocale();
    localelanselected = Intl.getCurrentLocale();
// FocusScope.of(context).requestFocus(new FocusNode());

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
            delegate!.Healthrecords,
            style: TextStyle(
              color: Colors.white,
              fontSize: localeforfont == "te"
                  ? MediaQuery.of(context).size.height * 0.020 // slightly smaller for Telugu
                  : MediaQuery.of(context).size.height * 0.026,
            ),

            // Text("Family Health Records",

            overflow: TextOverflow.ellipsis,
          ),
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
      body: Material(
        child: FutureBuilder<dynamic>(
            future: apiService.getFamilyDetailslistMain(userCardNum_Val ?? ''),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getfamilydetailsmainlist.isEmpty) {
                    getfamilydetailsmainlist =
                        snapshot.data.getfamilydetailsmainlist;
                    for (int i = 0;
                        i < snapshot.data.getfamilydetailsmainlist.length;
                        i++) {
                      getfamilydetailslist = getfamilydetailsmainlist[i];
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
                  } else if (excep.error == "invalid_token") {
                    customalertfortoken.showError(context);
                    return Container();
                  }
                }

                getfamilydetailsmainlist =
                    snapshot.data.getfamilydetailsmainlist;
                for (int i = 0;
                    i < snapshot.data.getfamilydetailsmainlist.length;
                    i++) {
                  getfamilydetailslist = getfamilydetailsmainlist[i];
                  // DoAPICall("CF0003702");
                }

                // REPLACE COLUMN WITH LISTVIEW IF U NEED FULL SCREEN CROLL
                return ListView(
                  children: <Widget>[
                    Container(
                      color: Colors.blue,
                      child: Container(
                        height: SizeConfig.blockSizeVertical * 14,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                            topLeft: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                          ),
                        ),

                        /* decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/banner_dropdown.png"),
                              fit: BoxFit.cover)),*/

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.height *
                                          0.010),
                                  color: Colors.blue,
                                ),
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
                                            0.014),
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
                                              value: myselectedfamilymember,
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
                                                delegate!.Selectmember,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  myselectedfamilymember =
                                                      newValue;

                                                  DoAPICall();
                                                  progressDialog?.showMaterial(
                                                      title: "Loading Data",
                                                      message: "Please wait");
                                                  // print(myselectedfamilymember);
                                                });
                                              },
                                              items: getfamilydetailsmainlist
                                                      ?.map(
                                                          (getfamilydetailslist) {
                                                    return new DropdownMenuItem(
                                                      child: new Text(
                                                        getfamilydetailslist
                                                                    .memberName !=
                                                                null
                                                            ? "${getfamilydetailslist.memberName}"
                                                            : "Member Name",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      value:
                                                          getfamilydetailslist
                                                              .cardNumber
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

                            /* SizedBox(
                                    height: SizeConfig.blockSizeVertical * 04),*/
                          ],
                        ),
                      ),
                    ),
                    Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.010,
                                  right: MediaQuery.of(context).size.height *
                                      0.010,
                                  top: MediaQuery.of(context).size.height * 0.0,
                                  bottom:
                                      MediaQuery.of(context).size.height * 0.0),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.008,
                                  right: MediaQuery.of(context).size.height *
                                      0.008,
                                  top: MediaQuery.of(context).size.height *
                                      0.015,
                                  bottom:
                                      MediaQuery.of(context).size.height * 0.0),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.005),
                                color: Color(0xffFFEFEF),
                                border: Border.all(
                                  color: Color(0xffFFC8C8),
                                  width: MediaQuery.of(context).size.height *
                                      0.001,
                                ),
                              ),

                              child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        "Card utilized amount",
                                        // "Used Card Limit",
                                        /* delegate!.CardUtilisation,
                                                            delegate!.Consumed,*/

                                        style: TextStyle(
                                            color: Color(0xffCB0000),
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                      ),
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
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              "₹ ",
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                            ),
                                            Text(
                                              utilizedamountvalstring,
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ),
                          ),
                        ]),
                    Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.010,
                                  right: MediaQuery.of(context).size.height *
                                      0.010,
                                  top: MediaQuery.of(context).size.height *
                                      0.010,
                                  bottom:
                                      MediaQuery.of(context).size.height * 0.0),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height *
                                      0.008,
                                  right: MediaQuery.of(context).size.height *
                                      0.008,
                                  top: MediaQuery.of(context).size.height *
                                      0.015,
                                  bottom:
                                      MediaQuery.of(context).size.height * 0.0),
                              width: double.infinity,
                              // height: SizeConfig.blockSizeVertical * 15,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.005),
                                color: Color(0xffEEFFEF),
                                border: Border.all(
                                  color: Color(0xff89BC8B),
                                  width: MediaQuery.of(context).size.height *
                                      0.001,
                                ),
                              ),

                              child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        "Available Card Limit",
                                        // delegate!.Available,

                                        style: TextStyle(
                                            color: Color(0xff149019),
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                      ),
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              "₹ ",
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                            ),
                                            Text(
                                              cardutilizationrecordsdetailsmain
                                                          .availableAmount !=
                                                      null
                                                  ? cardutilizationrecordsdetailsmain
                                                      .availableAmount!
                                                  : "NA",
                                              style: TextStyle(
                                                  color: Color(0xff445063),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ),
                          ),
                        ]),

/*
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal:
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.001,
                          vertical: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00),
                      color: Colors.white,
                      child: Card(
                        color: Colors.blueGrey[50],
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.006,
                              right: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.006,
                              bottom:
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.006,
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.006),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.005,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.0),
                                  width: double.infinity,
                                  // height: SizeConfig.blockSizeVertical * 15,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.005),
                                    color: Colors.white,
                                    border: Border.all(
                                      color: Colors.black26,
                                      width:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.001,
                                    ),
                                  ),

                                  */ /*margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/ /*

                                  child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005,
                                              horizontal: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0),
                                          alignment: Alignment.center,
                                          padding:
                                          const EdgeInsets.only(left: 0.0),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: <Widget>[
                                                Column(
                                                    mainAxisSize:
                                                    MainAxisSize.max,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        delegate
                                                            .CardUtilisation,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        delegate!.Consumed,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .blue[900],
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                    ]),
                                                Row(
                                                    mainAxisSize:
                                                    MainAxisSize.max,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        "₹ ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        utilizedamountvalstring,
                                                        style: TextStyle(
                                                            color: Colors.red,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                    ]),
                                              ]),
                                        ),
                                        Divider(color: Colors.black26),
                                        Container(
                                          margin: EdgeInsets.symmetric(
                                              vertical: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005,
                                              horizontal: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0),
                                          alignment: Alignment.center,
                                          padding:
                                          const EdgeInsets.only(left: 0.0),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: <Widget>[
                                                Column(
                                                    mainAxisSize:
                                                    MainAxisSize.max,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        delegate
                                                            .CardUtilisation,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        delegate!.Available,
                                                        style: TextStyle(
                                                            color: Colors
                                                                .blue[900],
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                    ]),
                                                Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        "₹ ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        cardutilizationrecordsdetailsmain
                                                            .availableAmount !=
                                                            null
                                                            ? cardutilizationrecordsdetailsmain
                                                            .availableAmount
                                                            : "NA",
                                                        style: TextStyle(
                                                            color: Colors.green,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                    ]),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ),
                    ),*/

                    SizedBox(height: SizeConfig.blockSizeVertical * 02),
                    utilizationCaseDetails.length > 0
                        ? Container(
                            child: ListView.builder(
                              physics: ScrollPhysics(),
                              // physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: utilizationCaseDetails.length,
                              itemBuilder: (BuildContext context, int index) {
                                for (int i = 0;
                                    i < utilizationCaseDetails.length;
                                    i++) {
                                  utilizationCaseDetailsForcard =
                                      utilizationCaseDetails[i];
                                }

                                return Padding(
                                  padding: (isExpand)
                                      ? EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          bottom: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.0,
                                        )
                                      : EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          bottom: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.012,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.0,
                                        ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: state[index] ?? false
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
                                        initiallyExpanded: index == selected,
                                        key: Key(selected.toString()),

                                        // key: PageStorageKey<String>(this.widget.headerTitle),

                                        title: Container(
                                            width: double.infinity,
                                            child: Text(
                                              "Case Id : ${utilizationCaseDetails[index].caseNo != null ? utilizationCaseDetails[index].caseNo : "NA"}",
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.026),
                                            )),
                                        trailing: state[index] ?? false
                                            ? Icon(Icons.remove,
                                                size: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.042,
                                                color: Color(0xFF2169B2))
                                            : Icon(Icons.add,
                                                size: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.042,
                                                color: Color(0xFF445063)),

                                        /* Icon(Icons.arrow_drop_up)
                                         : Icon(Icons.arrow_drop_down),*/

                                        // (isExpand)?Icon(Icons.arrow_drop_down,size: 32,color: Colors.pink,):Icon(Icons.arrow_drop_up,size: 32,color: Colors.blue),

                                        onExpansionChanged: (value) {
                                          setState(() {
                                            isExpand = value;
                                            state[index] = value;
                                          });

                                          /* if (value)
                                        setState(() {
                                          selected  = index;
                                        });
                                      else
                                        setState(() {
                                          selected  = -1;
                                        });*/
                                        },
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.00,
                                                vertical: 0.0),
                                            color: Colors.white,
                                            child:

                                                /*   Card(
                              color: Colors.red[50],
                              child: */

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
                                                      0.00,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00),
                                              child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                          right: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.010,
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
                                                      width: double.infinity,
                                                      // height: SizeConfig.blockSizeVertical * 15,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius
                                                            .circular(MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.005),
                                                        color: Colors.white,
                                                        border: Border.all(
                                                          color: Colors.black26,
                                                          width: MediaQuery.of(
                                                                      context)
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
                                                            /* Container(

                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                        .center,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.CaseNo,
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
                                                      ),
                                                      Text(
                                                          utilizationCaseDetails[index].caseNo !=
                                                              null
                                                              ? utilizationCaseDetails[index]
                                                              .caseNo
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          overflow:
                                                          TextOverflow
                                                              .ellipsis),
                                                    ]),
                                              ),*/

                                                            Container(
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
                                                                          utilizationCaseDetails[index].name != null
                                                                              ? utilizationCaseDetails[index]
                                                                                  .name!
                                                                              : "NA",
                                                                          maxLines:
                                                                              1,
                                                                          style: TextStyle(
                                                                              color: Colors.black87,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                          overflow: TextOverflow.ellipsis),
                                                                    ),
                                                                  ]),
                                                            ),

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
                                                              width: double
                                                                  .infinity,
                                                              // height: SizeConfig.blockSizeVertical * 15,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius: BorderRadius.circular(
                                                                    MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.005),
                                                                color: Color(
                                                                    0xffFFEFEF),
                                                                border:
                                                                    Border.all(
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
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          bottom: MediaQuery.of(context).size.height *
                                                                              0.010,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.00),
                                                                      child: Row(
                                                                          mainAxisSize: MainAxisSize
                                                                              .max,
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .start,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Text(
                                                                              delegate!.CaseStatus,
                                                                              style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                utilizationCaseDetails[index].caseStatus != null ? utilizationCaseDetails[index].caseStatus! : "NA",
                                                                                overflow: TextOverflow.ellipsis,
                                                                                maxLines: 1,
                                                                                style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              ),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          bottom: MediaQuery.of(context).size.height *
                                                                              0.010,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.00),
                                                                      child: Row(
                                                                          mainAxisSize: MainAxisSize
                                                                              .max,
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .start,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Text(
                                                                              delegate!.aasaraamount,
                                                                              style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                utilizationCaseDetails[index].aasaraAmount != null ? utilizationCaseDetails[index].aasaraAmount! : "NA",
                                                                                overflow: TextOverflow.ellipsis,
                                                                                maxLines: 1,
                                                                                style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                              ),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          bottom: MediaQuery.of(context).size.height *
                                                                              0.010,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.00),
                                                                      child: Row(
                                                                          mainAxisSize: MainAxisSize
                                                                              .max,
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .start,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Text(
                                                                              delegate!.Amount,
                                                                              style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            ),
                                                                            Text(
                                                                              utilizationCaseDetails[index].amount != null ? utilizationCaseDetails[index].amount! : "NA",
                                                                              style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          bottom: MediaQuery.of(context).size.height *
                                                                              0.010,
                                                                          top: MediaQuery.of(context).size.height *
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
                                                                                      utilizationCaseDetails[index].regdate != null ? utilizationCaseDetails[index].regdate! : "NA",
                                                                                      style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                  ]),
                                                                                  Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                    Text(
                                                                                      delegate!.DOD,
                                                                                      style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                    Text(
                                                                                      utilizationCaseDetails[index].dod != null ? utilizationCaseDetails[index].dod! : "NA",
                                                                                      style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                  ]),
                                                                                ])
                                                                          : Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: <Widget>[
                                                                                  Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                    Text(
                                                                                      delegate!.DOA,
                                                                                      style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                    Text(
                                                                                      utilizationCaseDetails[index].regdate != null ? utilizationCaseDetails[index].regdate! : "NA",
                                                                                      style: TextStyle(color: Color(0xff445063), fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                  ]),
                                                                                  Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                    Text(
                                                                                      delegate!.DOD,
                                                                                      style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                    ),
                                                                                    Text(
                                                                                      utilizationCaseDetails[index].dod != null ? utilizationCaseDetails[index].dod! : "NA",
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
                                                              width: double
                                                                  .infinity,
                                                              // height: SizeConfig.blockSizeVertical * 15,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius: BorderRadius.circular(
                                                                    MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.005),
                                                                color: Color(
                                                                    0xffEFF7FF),
                                                                border:
                                                                    Border.all(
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
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.005,
                                                                          right: MediaQuery.of(context).size.height *
                                                                              0.005,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          bottom:
                                                                              MediaQuery.of(context).size.height * 0.0),
                                                                      width: double
                                                                          .infinity,
                                                                      child: Column(
                                                                          crossAxisAlignment: CrossAxisAlignment
                                                                              .start,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(
                                                                              padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.00, right: 0, top: MediaQuery.of(context).size.height * 0.0, bottom: MediaQuery.of(context).size.height * 0.010),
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
                                                                                                    MaterialPageRoute(builder: (context) => ViewInvestigationsScreen(caseid: utilizationCaseDetails[index].caseId != null ? utilizationCaseDetails[index].caseId : "")),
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
                                                                                                    MaterialPageRoute(builder: (context) => ViewInvestigationsScreen(caseid: utilizationCaseDetails[index].caseId != null ? utilizationCaseDetails[index].caseId : "")),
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
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right:
                                                                              0,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.0,
                                                                          bottom:
                                                                              MediaQuery.of(context).size.height * 0.010),
                                                                      child: Row(
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Respiratoryrate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].respRate != null ? utilizationCaseDetails[index].respRate! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.02), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Pulserate,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].pulse != null ? utilizationCaseDetails[index].pulse! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.02), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right:
                                                                              0,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.0,
                                                                          bottom:
                                                                              MediaQuery.of(context).size.height * 0.010),
                                                                      child: Row(
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPLeft,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].bpl != null ? utilizationCaseDetails[index].bpl! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.02), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BPRight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].bpr != null ? utilizationCaseDetails[index].bpr! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.02), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right:
                                                                              0,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.0,
                                                                          bottom:
                                                                              MediaQuery.of(context).size.height * 0.010),
                                                                      child: Row(
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Height,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].height != null ? utilizationCaseDetails[index].height! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.020), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Weight,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].weight != null ? utilizationCaseDetails[index].weight! : "", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.020), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                    Container(
                                                                      padding: EdgeInsets.only(
                                                                          left: MediaQuery.of(context).size.height *
                                                                              0.00,
                                                                          right:
                                                                              0,
                                                                          top: MediaQuery.of(context).size.height *
                                                                              0.0,
                                                                          bottom:
                                                                              MediaQuery.of(context).size.height * 0.010),
                                                                      child: Row(
                                                                          mainAxisAlignment: MainAxisAlignment
                                                                              .spaceBetween,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.BMI,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].bmi != null ? utilizationCaseDetails[index].bmi! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.020), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                            Expanded(
                                                                              child: Row(mainAxisSize: MainAxisSize.max, mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                                                                                Text(
                                                                                  delegate!.Tempature,
                                                                                  style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: MediaQuery.of(context).size.height * 0.020),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                                Text(utilizationCaseDetails[index].temp != null ? utilizationCaseDetails[index].temp! : "NA", style: TextStyle(color: Colors.black87, fontSize: MediaQuery.of(context).size.height * 0.020), overflow: TextOverflow.ellipsis),
                                                                              ]),
                                                                            ),
                                                                          ]),
                                                                    ),
                                                                  ]),
                                                            ),

                                                            Container(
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
                                                                          .Hospital,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .blue,
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.022),
                                                                    ),
                                                                    Text(
                                                                      utilizationCaseDetails[index].hospName !=
                                                                              null
                                                                          ? utilizationCaseDetails[index]
                                                                              .hospName!
                                                                          : "NA",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black87,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.020),
                                                                    ),
                                                                  ]),
                                                            ),

                                                            /* Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.DOA,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .regdate !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .regdate
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),


                                                    ]),
                                              ),


                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.DOD,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .dod !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .dod
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                    ]),
                                              ),*/

                                                            Container(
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
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.022),
                                                                    ),
                                                                    Text(
                                                                      utilizationCaseDetails[index].complaints !=
                                                                              null
                                                                          ? utilizationCaseDetails[index]
                                                                              .complaints!
                                                                          : "NA",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black87,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.020),
                                                                    ),
                                                                  ]),
                                                            ),
                                                            Container(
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
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.022),
                                                                    ),
                                                                    Text(
                                                                      utilizationCaseDetails[index].diagnosis !=
                                                                              null
                                                                          ? utilizationCaseDetails[index]
                                                                              .diagnosis!
                                                                          : "NA",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black87,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.020),
                                                                    ),
                                                                  ]),
                                                            ),

                                                            Container(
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
                                                                          fontWeight: FontWeight
                                                                              .bold,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.022),
                                                                    ),
                                                                    Text(
                                                                      utilizationCaseDetails[index].surgery !=
                                                                              null
                                                                          ? utilizationCaseDetails[index]
                                                                              .surgery!
                                                                          : "NA",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black87,
                                                                          fontSize:
                                                                              MediaQuery.of(context).size.height * 0.020),
                                                                    ),
                                                                  ]),
                                                            ),

                                                            /* Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.Amount,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          utilizationCaseDetails[index]
                                                              .amount !=
                                                              null
                                                              ? utilizationCaseDetails[index]
                                                              .amount
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery
                                                                  .of(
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

                                                            /*   Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.FollowUpDate,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          utilizationCaseDetails[index]
                                                              .followupdate !=
                                                              null
                                                              ? utilizationCaseDetails[index]
                                                              .followupdate
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          */ /* overflow: TextOverflow
                                                              .ellipsis*/ /*
                                                        ),
                                                      ),
                                                    ]),
                                              ),


                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.FollowUpAmount,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          utilizationCaseDetails[index]
                                                              .folupAmount !=
                                                              null
                                                              ? utilizationCaseDetails[index]
                                                              .folupAmount
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                          */ /* overflow: TextOverflow
                                                              .ellipsis*/ /*
                                                        ),
                                                      ),
                                                    ]),
                                              ),


                                              */ /*   Container(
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
                                                          utilizationCaseDetails[index].aasaraAmount !=
                                                              null
                                                              ? utilizationCaseDetails[index]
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
                                                          */ /* */ /* overflow: TextOverflow
                                                              .ellipsis*/ /* */ /*
                                                        ),
                                                      ),
                                                    ]),
                                              ),*/ /*


                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate
                                                            .OperativeFindings,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        utilizationCaseDetails[index]
                                                            .operativeFindings !=
                                                            null
                                                            ? utilizationCaseDetails[index]
                                                            .operativeFindings
                                                            : "NA",
                                                        style: TextStyle(
                                                            color: Colors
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


                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.ipAdvice,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                      ),
                                                      Text(
                                                        utilizationCaseDetails[index]
                                                            .advice != null
                                                            ? utilizationCaseDetails[index]
                                                            .advice
                                                            : "NA",
                                                        style: TextStyle(
                                                            color: Colors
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

                                                            /*  GestureDetector(
                                                onTap: () {


                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            ViewInvestigationsScreen(
                                                                caseid: utilizationCaseDetails[index]
                                                                    .caseId !=
                                                                    null
                                                                    ? utilizationCaseDetails[index]
                                                                    .caseId
                                                                    : "")),
                                                  );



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

                                                            /*Container(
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
                                                            utilizationCaseDetails[index]
                                                                        .followupDate !=
                                                                    null
                                                                ? utilizationCaseDetails[index]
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
                                                            utilizationCaseDetails[index]
                                                                        .followupAmount !=
                                                                    null
                                                                ? utilizationCaseDetails[index]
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

                                                            /* Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.CaseStatus,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.blue,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      Flexible(
                                                        child: Text(
                                                          utilizationCaseDetails[index]
                                                              .caseStatus !=
                                                              null
                                                              ? utilizationCaseDetails[index]
                                                              .caseStatus
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery
                                                                  .of(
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

                                                            /* Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.only(top: 0,
                                                    bottom: MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.020),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment
                                                      .start,
                                                  crossAxisAlignment: CrossAxisAlignment
                                                      .center,
                                                  mainAxisSize: MainAxisSize
                                                      .max,
                                                  children: <Widget>[

                                                    SizedBox(
                                                        width: SizeConfig
                                                            .blockSizeHorizontal *
                                                            85,
                                                        height: SizeConfig
                                                            .blockSizeVertical *
                                                            6,
                                                        child: RaisedButton(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                              vertical: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.002,
                                                              horizontal:
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.006),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                  MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.014)),
                                                          onPressed: () {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder: (
                                                                      context) =>
                                                                      ViewInvestigationsScreen(
                                                                          caseid: utilizationCaseDetails[index]
                                                                              .caseId !=
                                                                              null
                                                                              ? utilizationCaseDetails[index]
                                                                              .caseId
                                                                              : "")),
                                                            );
                                                          },
                                                          color: Colors
                                                              .blue[100],
                                                          textColor: Colors
                                                              .blue[900],
                                                          child: Row(
                                                            mainAxisSize: MainAxisSize
                                                                .max,
                                                            children: <Widget>[
                                                              Expanded(
                                                                flex: 5,
                                                                child: Row(
                                                                    mainAxisSize: MainAxisSize
                                                                        .max,
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                    crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                    children: <
                                                                        Widget>[
                                                                      Text(
                                                                        delegate
                                                                            .ViewInvestigations,
                                                                        style: TextStyle(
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
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Row(
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                    mainAxisSize: MainAxisSize
                                                                        .max,
                                                                    children: <
                                                                        Widget>[
                                                                      IconButton(
                                                                        onPressed: () {
                                                                          setState(() {
//                          this.quantity = this.incrementQuantity(this.quantity);
                                                                          });
                                                                        },
                                                                        iconSize: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.030,
                                                                        icon: Icon(
                                                                            Icons
                                                                                .arrow_forward_ios_rounded),
                                                                        color: Colors
                                                                            .blue[900],
                                                                      )
                                                                    ]),
                                                              ),
                                                            ],
                                                          ),
                                                        )),
                                                  ],
                                                ),
                                              ),*/

                                                            /* Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    children: <Widget>[
                                                      Text(
                                                        delegate!.Vitals,
                                                        style: TextStyle(
                                                            color:
                                                            Colors.amber,
                                                            fontWeight:
                                                            FontWeight
                                                                .bold,
                                                            fontSize: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.025),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ]),
                                              ),




                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate
                                                                    .Respiratoryrate,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .respRate !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .respRate
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                      Expanded(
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
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate
                                                                    .Pulserate,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .pulse !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .pulse
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                    ]),
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.BPLeft,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .bpl !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .bpl
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                      Expanded(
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
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate
                                                                    .BPRight,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .bpr !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .bpr
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                    ]),
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.Height,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .height !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .height
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                      Expanded(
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
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.Weight,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .weight !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .weight
                                                                      : "",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                    ]),
                                              ),
                                              
                                              
                                              
                                              
                                              
                                              Container(
                                                
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right: 0,
                                                    top:
                                                    MediaQuery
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
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                                            CrossAxisAlignment
                                                                .start,
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate!.BMI,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .bmi !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .bmi
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                      Expanded(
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
                                                            children: <
                                                                Widget>[
                                                              Text(
                                                                delegate
                                                                    .Tempature,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .blue,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.022),
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              Text(
                                                                  utilizationCaseDetails[index]
                                                                      .temp !=
                                                                      null
                                                                      ? utilizationCaseDetails[index]
                                                                      .temp
                                                                      : "NA",
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black87,
                                                                      fontSize:
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.022),
                                                                  overflow:
                                                                  TextOverflow
                                                                      .ellipsis),
                                                            ]),
                                                      ),
                                                    ]),
                                              ),*/
                                                          ]),
                                                    ),
                                                  ]),
                                            ),
                                          ),

                                          // ),
                                        ]),
                                  ),
                                );
                              },
                            ),
                          )
                        : Container(),
                    utilizationCaseDetails.length > 0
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
                                  // onPressed: () {},
                                  // color: Colors.white,
                                  // textColor: Colors.black54,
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
                                                "NO Health Records Found",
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

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      utilizationCaseDetails.clear();
      if (intenet != null && intenet) {
        if (useridValue != null && myselectedfamilymember != null) {
          var user = await apiService.getCardUtilizationRecorddetailsMain(
              useridValue, myselectedfamilymember!);

          if (user.ErrorMessage != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(user.ErrorMessage!));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            setState(() {
              cardutilizationrecordsdetailsmain = user;

              if (cardutilizationrecordsdetailsmain.availableAmount != null) {
                availableamountval =
                    cardutilizationrecordsdetailsmain.availableAmount;
                utilizedamountval = 2500000 - int.parse(availableamountval!);
                utilizedamountvalstring = utilizedamountval.toString();
              }
              utilizationCaseDetails =
                  cardutilizationrecordsdetailsmain.healthCardRecords!;
              for (int i = 0; i < utilizationCaseDetails.length; i++) {
                utilizationCaseDetailsForcard = utilizationCaseDetails[i];
              }
            });
            progressDialog?.dismiss();
          }

          /*
            try {
              if (user.isEmpty) {
                setState(() {
                  cardutilizationrecordsdetailsmain = user;
                  utilizationCaseDetails = cardutilizationrecordsdetailsmain.utilizationCaseDetails;

                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Not Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);}
            }
            catch(_) {
              String? errormessage = user.errormessage;
              if(errormessage != null)
              {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }



            setState(() {
              cardutilizationrecordsdetailsmain = user;
              utilizationCaseDetails = cardutilizationrecordsdetailsmain.utilizationCaseDetails;
            });
            progressDialog?.dismiss();
*/
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Wrong Credentials", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforfullcarddetails(
      String useridValueval, String cardnumval) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      utilizationCaseDetails.clear();
      if (intenet != null && intenet) {
        if (useridValueval != null && cardnumval != null) {
          var user = await apiService.getCardUtilizationRecorddetailsMain(
              useridValueval, cardnumval);
          print("user  DoAPICallforfullcarddetails: ${user.ErrorMessage}");

          if (user.ErrorMessage != null) {
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(user.ErrorMessage!));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            setState(() {
              cardutilizationrecordsdetailsmain = user;
              if (cardutilizationrecordsdetailsmain.availableAmount != null) {
                availableamountval =
                    cardutilizationrecordsdetailsmain.availableAmount;
                utilizedamountval = 2500000 - int.parse(availableamountval!);
                utilizedamountvalstring = utilizedamountval.toString();
              }
              utilizationCaseDetails =
                  cardutilizationrecordsdetailsmain.healthCardRecords!;
              for (int i = 0; i < utilizationCaseDetails.length; i++) {
                utilizationCaseDetailsForcard = utilizationCaseDetails[i];
              }
            });
            // progressDialog?.dismiss();
          }

          /*
            try {
              if (user.isEmpty) {
                setState(() {
                  cardutilizationrecordsdetailsmain = user;
                  utilizationCaseDetails = cardutilizationrecordsdetailsmain.utilizationCaseDetails;

                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Not Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);}
            }
            catch(_) {
              String? errormessage = user.errormessage;
              if(errormessage != null)
              {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }



            setState(() {
              cardutilizationrecordsdetailsmain = user;
              utilizationCaseDetails = cardutilizationrecordsdetailsmain.utilizationCaseDetails;
            });
            progressDialog?.dismiss();
*/
        } else {
          // progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Wrong Credentials", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
