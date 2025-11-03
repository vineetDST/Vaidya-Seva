import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:ysraarogyasri_app/MyWidgets/MyCheckBox.dart';
import 'package:ysraarogyasri_app/models/Procedure_categorylist.dart';
import 'package:ysraarogyasri_app/models/Procedure_subcategorylist.dart';
import 'package:ysraarogyasri_app/models/Procedure_typelist.dart';
import 'package:ysraarogyasri_app/models/getcasefinallist.dart';
import 'package:ysraarogyasri_app/models/procedurelist.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';

import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';

import '../../Alerts/custom_alert_forallscreens.dart';

class ProcedureSearchScreen extends StatefulWidget {
  int selectedIndex = 0;

  ProcedureSearchScreen({
    Key? key,
  }) : super(key: key);

  @override
  _ProcedureSearchScreenState createState() => _ProcedureSearchScreenState();
}

class _ProcedureSearchScreenState extends State<ProcedureSearchScreen> {
  int _selectedIndex = 0;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CaseNumberEditTextController = TextEditingController();
  List<GetCaseFinalList> displaycasefinallistmain = [];
  GetCaseFinalList discasedisplayfinallist = new GetCaseFinalList();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();

  List<ProcedurecategoryList> proccategorylistmain = [];
  List<ProcedureTypeList> proctypelistmain = [];
  ProcedureTypeList? proceduretype;

  List SchemeTypeList = [
    "Aarogyasri"
    /*  "Aarogya Raksha",
    "Employee Health Scheme"*/
  ];
  String? myschemetype;
  String? myproceduretype;
  String? myselectedschemetypesend;

  ProgressDialog? progressDialog;
  TextEditingController searchEditTextController = TextEditingController();

  bool isExpand = false;
  int selected = -1;

  List<ProcedureList> getprocedurelist = [];
  List<ProcedureList> displayfinallistmainaftersearch = [];
  List<ProceduresubcategoryList> procsubcategorylistMain = [];
  ProceduresubcategoryList proceduresubcategory =
      new ProceduresubcategoryList();

  // Not Used
  ProcedureList? displayfinallist = new ProcedureList();

  StateSetter? _setState;
  String searchedtextval = "";

  String? ErrorMessage;
  List FamilyTypeList = ["Category", "Sub - Category"];
  String? categoryselectedvalue;
  String? subcategoryselectedvalue;
  String? locale;
  bool ipboolval = false;
  bool shorttermboolval = false;
  bool daycareboolval = false;
  int _1questionvalue = -1;
  String _1questionvaluesend = "";
  ProcedurecategoryList? procedurecategory;

  String sendcheckboxval = "";
  int loadmoreval = 1;
  Map<int, bool> state = {};

  @override
  void initState() {
    setState(() {
      isExpand = false;
    });

    getSharedPrefs();
/*
    final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);
    String category = _multiplefilter.selectedcategory;
    print(category);
*/
    super.initState();
  }

/*
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);
    String category = _multiplefilter.selectedcategory;
    print(category);
  }
*/

  Future getSharedPrefs() async {
    ProcedureCateListLanding();

    /*  DoAPICall();
    ProcedureCateList();*/

    /* final _multiplefilter = Provider.of<MultipleNotifierForFiltering>(context);
    String category = _multiplefilter.selectedcategory;
    print(category);*/
  }

  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < getprocedurelist.length; i++) {
        displayfinallist = getprocedurelist?[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if (displayfinallist == null &&
            displayfinallist!.procedureName!
                .toLowerCase()
                .contains(query.toLowerCase())) {
          setState(() {
            displayfinallistmainaftersearch.add(getprocedurelist[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < getprocedurelist.length; i++) {
        setState(() {
          displayfinallistmainaftersearch.add(getprocedurelist[i]);
        });
      }
    }
  }

  void showSnackBarMessage(String? message, bool? colors) {
    if (scaffoldKey.currentContext != null) {
      ScaffoldMessenger.of(scaffoldKey.currentContext!).showSnackBar(
        SnackBar(
            content: Text(message!),
            behavior: SnackBarBehavior.floating, // optional
            duration: Duration(seconds: 3),
            backgroundColor: (colors == true || colors != null)
                ? Colors.deepOrange
                : Colors.black),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    locale = Intl.getCurrentLocale();
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    setState(() {
      if (locale != "en") {
        SchemeTypeList = ["ఆరోగ్యశ్రీ"];
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text(delegate!.proceduresearch),
          centerTitle: true,
          bottomOpacity: 0.0,
          elevation: 0.0,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: Material(
        child: Container(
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
                topRight:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
                topLeft:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
              ),
              color: Colors.white,
            ),
            child: ListView(
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                        MediaQuery.of(context).size.height * 0.010),
                    color: Colors.blue,
                  ),
                  height: SizeConfig.blockSizeVertical * 26,
                  margin: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.020,
                      right: MediaQuery.of(context).size.height * 0.020,
                      top: MediaQuery.of(context).size.height * 0.015,
                      bottom: MediaQuery.of(context).size.height * 0.015),
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.00,
                      top: MediaQuery.of(context).size.height * 0.005,
                      bottom: MediaQuery.of(context).size.height * 0.005),
                  child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        /* Row(children: [

                        Expanded(

                          flex: 5,
                          child: Container(
                            height: MediaQuery
                                .of(context)
                                .size
                                .height * 0.060,
                            margin: EdgeInsets.only(
                                left: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.020,
                                right: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.017,
                                top: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010,
                                bottom: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010,
                                right: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010,
                                top: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010,
                                bottom: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010),
                            // color: Colors.white,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: ButtonTheme(
                                      alignedDropdown: true,
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: myschemetype,
                                        iconSize: 30,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                        ),
                                        hint: Text(delegate!.selectscheme),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            displaycasefinallistmain.clear();

                                            displayfinallistmainaftersearch.clear();

                                            myschemetype = newValue;

                                            DoAPICallwithFilters();
                                            ProcedureCateList();


                                            categoryselectedvalue = null;
                                            subcategoryselectedvalue = null;
                                            procsubcategorylistMain.clear();
                                            _1questionvalue = -1;
                                            ipboolval = false;
                                            shorttermboolval = false;
                                            daycareboolval = false;


                                            if (newValue == "Aarogyasri" ) {
                                              myselectedschemetypesend == "asri";
                                            }
                                            else if (newValue == "ఆరోగ్యశ్రీ" ) {
                                              myselectedschemetypesend == "asri";
                                            }
                                            else
                                            if (newValue == "Aarogya Raksha") {
                                              myselectedschemetypesend == "aarogya";
                                            } else {
                                              myselectedschemetypesend == "ehs";
                                            }


                                            // print(myschemetype);
                                          });
                                        },
                                        items: SchemeTypeList?.map((item) {
                                          return new DropdownMenuItem(
                                            child: new Text(
                                              item,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            value: item.toString(),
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




                        Expanded(

                          flex: 1,
                          child: Container(
                            margin: EdgeInsets.only(
                                left: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.005,
                                right: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.025,
                                top: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.0,
                                bottom: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.020),
                            */ /* padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.005,
                      right: MediaQuery.of(context).size.height * 0.025,
                      top: MediaQuery.of(context).size.height * 0.020,
                      bottom: MediaQuery.of(context).size.height * 0.020),*/ /*
                            child:
                            // Icon(Icons.filter_alt_sharp),


                            IconButton(
                                icon: Icon(Icons.filter_alt,

                                  size: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.060,
                                  color: Color(0xFFB7E2FF),
                                ),
                                onPressed: () async {


                                  */ /*  setState(() {
                        displaycasefinallistmain.clear();
                        displayfinallistmainaftersearch.clear();
                      });*/ /*


                                  */ /* Navigator.of(context).push(
                       MaterialPageRoute(
                         builder: (BuildContext context) {
                           return ProcedureSearchScreenTest();
                         },
                       ),*/ /*


                                  */ /*  if(myselectedschemetypesend == null){
                     print(myschemetype);
                     final snackBar = SnackBar(content: Text("Please Select Scheme to get Categories"), backgroundColor: Colors.deepOrange);
                     scaffoldKey.currentState?.showSnackBar(snackBar);
                   }
                   else {
                     customalert.showBeneficiary(context, proccategorylistmain, myselectedschemetypesend);
                   }*/ /*


                                  if (myschemetype == null) {
                                    final snackBar = SnackBar(content: Text(
                                        "Please Select Scheme to get Categories"),
                                        backgroundColor: Colors.deepOrange);
                                    scaffoldKey.currentState?.showSnackBar(snackBar);
                                  } else {
                                    showDialog(
                                      // barrierDismissible: false,
                                        context: context,
                                        builder: (BuildContext context) {
                                          return StatefulBuilder(
                                              builder: (context, setState) {
                                                _setState = setState;

                                                */ /* procedurecategory = new ProcedurecategoryList();
                                   proceduresubcategory = new ProceduresubcategoryList();
                                   progressDialog = ProgressDialog(context: context, barrierDismissible: false);*/ /*

                                                ConnectivityService connectivityservice = new ConnectivityService();
                                                APIService apiService = new APIService();
                                                ExceptionHandle excep;


                                                void _handle1questionchanges(int value) {
                                                  setState(() {
                                                    _1questionvalue = value;

                                                    switch (_1questionvalue) {
                                                      case 5:

                                                        ipboolval = true;
                                                        shorttermboolval= true;
                                                        daycareboolval= true;
                                                        _1questionvaluesend = "";
*/ /*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/ /*
                                                        break;
                                                      case 0:
                                                        _1questionvaluesend = "Y";
*/ /*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/ /*
                                                        break;
                                                    }
                                                  });
                                                }


                                                return
                                                  Dialog(
                                                    // backgroundColor : Colors.black12,
                                                    insetPadding: EdgeInsets.all(
                                                        MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height * 0.010),
                                                    child:

                                                    Scrollbar(
                                                      child:
                                                      SingleChildScrollView(
                                                        // physics: ScrollPhysics(),
                                                        physics: const PageScrollPhysics(
                                                            parent: ClampingScrollPhysics()),
                                                        child:

                                                        Container(
                                                          // height:MediaQuery.of(context).size.height * 0.090 ,
                                                          width: double.infinity,
                                                          alignment: Alignment
                                                              .center,
                                                          margin: EdgeInsets.only(
                                                            left: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height * 0.0,
                                                            top: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height * 0.00,
                                                            bottom: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height * 0.00,
                                                            right: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height * 0.0,
                                                          ),
                                                          padding: EdgeInsets.all(
                                                              MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height * 0.0),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height * 0.005),
                                                            color: Colors.white,
                                                          ),
                                                          child:

                                                          Column(
                                                            // mainAxisSize: MainAxisSize.min,
                                                            children: <Widget>[
                                                              // SizedBox(height: 10.0),

                                                              Icon(
                                                                Icons.filter_alt,
                                                                color: Colors.green,
                                                                size: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height * 0.065,
                                                              ),
                                                              // const SizedBox(height: 5.0),
                                                              Text(
                                                                "Filters",
                                                                style: TextStyle(
                                                                    fontSize: MediaQuery
                                                                        .of(context)
                                                                        .size
                                                                        .height *
                                                                        0.030,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight: FontWeight
                                                                        .bold),
                                                                textAlign: TextAlign
                                                                    .center,
                                                              ),
                                                              Divider(
                                                                color: Colors.blue,
                                                                height: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height * 0.007,
                                                              ),

                                                              Container(
                                                                margin: EdgeInsets
                                                                    .all(MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height * 0.00),
                                                                child:
                                                                Card(
                                                                  elevation: MediaQuery
                                                                      .of(context)
                                                                      .size
                                                                      .height *
                                                                      0.00,
                                                                  margin: EdgeInsets
                                                                      .all(
                                                                      MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  color: Colors
                                                                      .white,
                                                                  // color: Colors.green[500],
                                                                  // color: Colors.blueGrey[50],
                                                                  // color:    [Colors.green[400]!, Colors.green[300]],
                                                                  child:
                                                                  Container(
                                                                    padding: EdgeInsets
                                                                        .only(
                                                                        left: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.003,
                                                                        right: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.003,
                                                                        bottom: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.003,
                                                                        top: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.025),
                                                                    child: Column(
                                                                        crossAxisAlignment: CrossAxisAlignment
                                                                            .start,
                                                                        children: <
                                                                            Widget>[


                                                                          Container(
                                                                            padding: EdgeInsets
                                                                                .only(
                                                                                left: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                right: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                top: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                bottom: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.0),
                                                                            width: double
                                                                                .infinity,
                                                                            // height: SizeConfig.blockSizeVertical * 15,
                                                                            */ /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/ /*
                                                                            child: Column(
                                                                                crossAxisAlignment: CrossAxisAlignment
                                                                                    .start,
                                                                                children: <
                                                                                    Widget>[
                                                                                  Container(
                                                                                    padding: EdgeInsets
                                                                                        .only(
                                                                                        left: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.00,
                                                                                        right: 0,
                                                                                        top: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.0,
                                                                                        bottom: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.005),
                                                                                    child: Row(
                                                                                        mainAxisSize: MainAxisSize
                                                                                            .max,
                                                                                        mainAxisAlignment: MainAxisAlignment
                                                                                            .start,
                                                                                        crossAxisAlignment: CrossAxisAlignment
                                                                                            .center,
                                                                                        children: <
                                                                                            Widget>[


                                                                                          Expanded(
                                                                                            child:
                                                                                            Column(
                                                                                                mainAxisAlignment: MainAxisAlignment
                                                                                                    .start,
                                                                                                crossAxisAlignment: CrossAxisAlignment
                                                                                                    .start,
                                                                                                children: <
                                                                                                    Widget>[

                                                                                                  Container(
                                                                                                    padding: EdgeInsets
                                                                                                        .only(
                                                                                                        left: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.025,
                                                                                                        right: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.025,
                                                                                                        top: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.005,
                                                                                                        bottom: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.010),
                                                                                                    height: MediaQuery
                                                                                                        .of(
                                                                                                        context)
                                                                                                        .size
                                                                                                        .height *
                                                                                                        0.080,
                                                                                                    child: Container(
                                                                                                      decoration: BoxDecoration(
                                                                                                        borderRadius: BorderRadius
                                                                                                            .circular(
                                                                                                            MediaQuery
                                                                                                                .of(
                                                                                                                context)
                                                                                                                .size
                                                                                                                .height *
                                                                                                                0.012),
                                                                                                        color: Colors
                                                                                                            .white,
                                                                                                        boxShadow: [
                                                                                                          BoxShadow(
                                                                                                              spreadRadius: 1),
                                                                                                        ],
                                                                                                      ),
                                                                                                      padding: EdgeInsets
                                                                                                          .only(
                                                                                                          left: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.005,
                                                                                                          right: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.015,
                                                                                                          top: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.00),
                                                                                                      // color: Colors.white,
                                                                                                      child: Row(
                                                                                                        mainAxisAlignment:
                                                                                                        MainAxisAlignment
                                                                                                            .spaceBetween,
                                                                                                        children: <
                                                                                                            Widget>[
                                                                                                          Expanded(
                                                                                                            child: DropdownButtonHideUnderline(
                                                                                                              child: ButtonTheme(
                                                                                                                alignedDropdown: true,
                                                                                                                child: DropdownButton<
                                                                                                                    String>(
                                                                                                                  isExpanded: true,
                                                                                                                  value: categoryselectedvalue,
                                                                                                                  iconSize: MediaQuery
                                                                                                                      .of(
                                                                                                                      context)
                                                                                                                      .size
                                                                                                                      .height *
                                                                                                                      0.040,
                                                                                                                  // icon: (null),
                                                                                                                  style: TextStyle(
                                                                                                                    color: Colors
                                                                                                                        .black54,
                                                                                                                    fontSize: MediaQuery
                                                                                                                        .of(
                                                                                                                        context)
                                                                                                                        .size
                                                                                                                        .height *
                                                                                                                        0.022,
                                                                                                                  ),
                                                                                                                  hint: Text(
                                                                                                                    'Category',
                                                                                                                    overflow: TextOverflow
                                                                                                                        .ellipsis,),
                                                                                                                  onChanged: (
                                                                                                                      String newValue) {

                                                                                                                    setState(() {
                                                                                                                      categoryselectedvalue =
                                                                                                                          newValue;
                                                                                                                      procsubcategorylistMain
                                                                                                                          .clear();


                                                                                                                      subcategoryselectedvalue =
                                                                                                                      null;

                                                                                                                      GetSubCategory(
                                                                                                                          categoryselectedvalue);

                                                                                                                      progressDialog
                                                                                                                          .showMaterial(
                                                                                                                          title: "Loading Data",
                                                                                                                          message: "Please wait");


*/ /*



                                                                                                         connectivityservice.checkconnectivity().then((intenet) async {
                                                                                                           if (intenet != null && intenet) {
                                                                                                             if (myschemetype == null || myschemetype == "Aarogyasri") {


                                                                                                               var user = await apiService.ProcedureSubCategoryList("asri", subcategoryselectedvalue);


                                                                                                               try {
                                                                                                                 if (user.getproceduresubcategorylist.isEmpty) {
                                                                                                                   setState(() {
                                                                                                                     procsubcategorylistMain = user.getproceduresubcategorylist;
                                                                                                                   });
                                                                                                                   progressDialog?.dismiss();

                                                                                                                   Fluttertoast.showToast(
                                                                                                                       msg: 'Data Found', toastLength: Toast.LENGTH_LONG);


                                                                                                                 }
                                                                                                               } catch (_) {
                                                                                                                 excep = user;
                                                                                                                 String? errormessage = excep.message;
                                                                                                                 if (errormessage!.isNotEmpty) {
                                                                                                                   progressDialog?.dismiss();

                                                                                                                   Fluttertoast.showToast(
                                                                                                                       msg: ErrorMessage??"null", toastLength: Toast.LENGTH_LONG);


                                                                                                                 }
                                                                                                               }

                                                                                                               setState(() {
                                                                                                                 procsubcategorylistMain = user.getproceduresubcategorylist;
                                                                                                                 print(procsubcategorylistMain);

                                                                                                               });



                                                                                                               progressDialog?.dismiss();





                                                                                                             }
                                                                                                           }else {
                                                                                                             progressDialog?.dismiss();

                                                                                                             Fluttertoast.showToast(msg: 'No Internet Connectivity', toastLength: Toast.LENGTH_LONG);

                                                                                                           }
                                                                                                         });


*/ /*


                                                                                                                    });
                                                                                                                  },
                                                                                                                  items: proccategorylistmain
                                                                                                                      ?.map((
                                                                                                                      procedurecategory) {
                                                                                                                    String slocname =
                                                                                                                        procedurecategory
                                                                                                                            .id;
                                                                                                                    // print(slocname);
                                                                                                                    return new DropdownMenuItem(
                                                                                                                      child: new Text(
                                                                                                                        procedurecategory
                                                                                                                            .name !=
                                                                                                                            null
                                                                                                                            ? "${procedurecategory
                                                                                                                            .name}"
                                                                                                                            : "Category Name",
                                                                                                                        overflow:
                                                                                                                        TextOverflow
                                                                                                                            .ellipsis,
                                                                                                                      ),
                                                                                                                      value: procedurecategory
                                                                                                                          .id
                                                                                                                          .toString(),
                                                                                                                    );
                                                                                                                  })
                                                                                                                      ?.toList() ??
                                                                                                                      [
                                                                                                                      ],
                                                                                                                ),
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ],
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ]
                                                                                            ),
                                                                                          ),

                                                                                        ]),
                                                                                  ),
                                                                                ]),
                                                                          ),


                                                                          Container(
                                                                            padding: EdgeInsets
                                                                                .only(
                                                                                left: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                right: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                top: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.005,
                                                                                bottom: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.0),
                                                                            width: double
                                                                                .infinity,
                                                                            // height: SizeConfig.blockSizeVertical * 15,
                                                                            */ /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/ /*
                                                                            child: Column(
                                                                                crossAxisAlignment: CrossAxisAlignment
                                                                                    .start,
                                                                                children: <
                                                                                    Widget>[
                                                                                  Container(
                                                                                    padding: EdgeInsets
                                                                                        .only(
                                                                                        left: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.00,
                                                                                        right: 0,
                                                                                        top: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.0,
                                                                                        bottom: MediaQuery
                                                                                            .of(
                                                                                            context)
                                                                                            .size
                                                                                            .height *
                                                                                            0.005),
                                                                                    child: Row(
                                                                                        mainAxisSize: MainAxisSize
                                                                                            .max,
                                                                                        mainAxisAlignment: MainAxisAlignment
                                                                                            .start,
                                                                                        crossAxisAlignment: CrossAxisAlignment
                                                                                            .center,
                                                                                        children: <
                                                                                            Widget>[

                                                                                          Expanded(
                                                                                            child:
                                                                                            Column(
                                                                                                mainAxisAlignment: MainAxisAlignment
                                                                                                    .start,
                                                                                                crossAxisAlignment: CrossAxisAlignment
                                                                                                    .start,
                                                                                                children: <
                                                                                                    Widget>[

                                                                                                  Container(
                                                                                                    padding: EdgeInsets
                                                                                                        .only(
                                                                                                        left: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.025,
                                                                                                        right: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.025,
                                                                                                        top: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.005,
                                                                                                        bottom: MediaQuery
                                                                                                            .of(
                                                                                                            context)
                                                                                                            .size
                                                                                                            .height *
                                                                                                            0.010),
                                                                                                    height: MediaQuery
                                                                                                        .of(
                                                                                                        context)
                                                                                                        .size
                                                                                                        .height *
                                                                                                        0.080,
                                                                                                    child: Container(
                                                                                                      decoration: BoxDecoration(
                                                                                                        borderRadius: BorderRadius
                                                                                                            .circular(
                                                                                                            MediaQuery
                                                                                                                .of(
                                                                                                                context)
                                                                                                                .size
                                                                                                                .height *
                                                                                                                0.012),
                                                                                                        color: Colors
                                                                                                            .white,
                                                                                                        boxShadow: [
                                                                                                          BoxShadow(
                                                                                                              spreadRadius: 1),
                                                                                                        ],
                                                                                                      ),
                                                                                                      padding: EdgeInsets
                                                                                                          .only(
                                                                                                          left: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.005,
                                                                                                          right: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.015,
                                                                                                          top: MediaQuery
                                                                                                              .of(
                                                                                                              context)
                                                                                                              .size
                                                                                                              .height *
                                                                                                              0.00),
                                                                                                      // color: Colors.white,
                                                                                                      child: Row(
                                                                                                        mainAxisAlignment:
                                                                                                        MainAxisAlignment
                                                                                                            .spaceBetween,
                                                                                                        children: <
                                                                                                            Widget>[
                                                                                                          Expanded(
                                                                                                            child: DropdownButtonHideUnderline(
                                                                                                              child: ButtonTheme(
                                                                                                                alignedDropdown: true,
                                                                                                                child: DropdownButton<
                                                                                                                    String>(
                                                                                                                  isExpanded: true,
                                                                                                                  value: subcategoryselectedvalue,
                                                                                                                  iconSize: MediaQuery
                                                                                                                      .of(
                                                                                                                      context)
                                                                                                                      .size
                                                                                                                      .height *
                                                                                                                      0.040,
                                                                                                                  // icon: (null),
                                                                                                                  style: TextStyle(
                                                                                                                    color: Colors
                                                                                                                        .black54,
                                                                                                                    fontSize: MediaQuery
                                                                                                                        .of(
                                                                                                                        context)
                                                                                                                        .size
                                                                                                                        .height *
                                                                                                                        0.022,
                                                                                                                  ),
                                                                                                                  hint: Text(
                                                                                                                    'Sub - Category',
                                                                                                                    overflow: TextOverflow
                                                                                                                        .ellipsis,),
                                                                                                                  onChanged: (
                                                                                                                      String newValue) {
                                                                                                                    setState(() {
                                                                                                                      subcategoryselectedvalue =
                                                                                                                          newValue;
                                                                                                                    });
                                                                                                                  },
                                                                                                                  items: procsubcategorylistMain
                                                                                                                      ?.map((
                                                                                                                      proceduresubcategory) {
                                                                                                                    String slocname =
                                                                                                                        proceduresubcategory
                                                                                                                            .id;
                                                                                                                    // print(slocname);
                                                                                                                    return new DropdownMenuItem(
                                                                                                                      child: new Text(
                                                                                                                        proceduresubcategory
                                                                                                                            .name !=
                                                                                                                            null
                                                                                                                            ? "${proceduresubcategory
                                                                                                                            .name}"
                                                                                                                            : "Category Name",
                                                                                                                        overflow:
                                                                                                                        TextOverflow
                                                                                                                            .ellipsis,
                                                                                                                      ),
                                                                                                                      value: proceduresubcategory
                                                                                                                          .id
                                                                                                                          .toString(),
                                                                                                                    );
                                                                                                                  })
                                                                                                                      ?.toList() ??
                                                                                                                      [
                                                                                                                      ],
                                                                                                                ),
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ],
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ]
                                                                                            ),
                                                                                          ),

                                                                                        ]),
                                                                                  ),
                                                                                ]),
                                                                          ),


                                                                          //question 1

                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"
                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Container(
                                                                              margin: EdgeInsets
                                                                                  .all(
                                                                                  MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.0),
                                                                              child: Column(
                                                                                crossAxisAlignment: CrossAxisAlignment
                                                                                    .start,
                                                                                children: <
                                                                                    Widget>[
                                                                                  Container(
                                                                                      padding: EdgeInsets
                                                                                          .only(
                                                                                          top: MediaQuery
                                                                                              .of(
                                                                                              context)
                                                                                              .size
                                                                                              .height *
                                                                                              0.016,
                                                                                          bottom: MediaQuery
                                                                                              .of(
                                                                                              context)
                                                                                              .size
                                                                                              .height *
                                                                                              0.016,
                                                                                          left: MediaQuery
                                                                                              .of(
                                                                                              context)
                                                                                              .size
                                                                                              .height *
                                                                                              0.026),
                                                                                      child: Text(
                                                                                          "Procedure Type",
                                                                                          style: TextStyle(
                                                                                            inherit: true,
                                                                                            fontSize: MediaQuery
                                                                                                .of(
                                                                                                context)
                                                                                                .size
                                                                                                .height *
                                                                                                0.026,
                                                                                            fontWeight: FontWeight
                                                                                                .bold,
                                                                                            color: Color(
                                                                                                0xff025877),
                                                                                          ))),
                                                                                  Row(
                                                                                    mainAxisAlignment: MainAxisAlignment
                                                                                        .spaceEvenly,
                                                                                    children: <
                                                                                        Widget>[
                                                                                      Row(
                                                                                          mainAxisAlignment:
                                                                                          MainAxisAlignment
                                                                                              .spaceEvenly,
                                                                                          children: <
                                                                                              Widget>[
                                                                                            new Radio(
                                                                                              visualDensity: const VisualDensity(
                                                                                                  horizontal: VisualDensity
                                                                                                      .minimumDensity,
                                                                                                  vertical: VisualDensity
                                                                                                      .minimumDensity),
                                                                                              value: 5,
                                                                                              groupValue: _1questionvalue,
                                                                                              onChanged: _handle1questionchanges,
                                                                                            ),
                                                                                            new Container(
                                                                                              decoration: BoxDecoration(
                                                                                                borderRadius: BorderRadius
                                                                                                    .circular(
                                                                                                    10),
                                                                                                color: _1questionvalue ==
                                                                                                    -1 ||
                                                                                                    _1questionvalue ==
                                                                                                        0
                                                                                                    ? Colors
                                                                                                    .white
                                                                                                    : Colors
                                                                                                    .green,
                                                                                                boxShadow: [
                                                                                                  BoxShadow(
                                                                                                      spreadRadius: 1),
                                                                                                ],
                                                                                              ),
                                                                                              //     width: MediaQuery.of(context).size.height * 0.070,
                                                                                              padding: EdgeInsets
                                                                                                  .all(
                                                                                                  5.0),
                                                                                              child: Row(
                                                                                                  crossAxisAlignment:
                                                                                                  CrossAxisAlignment
                                                                                                      .start,
                                                                                                  mainAxisAlignment:
                                                                                                  MainAxisAlignment
                                                                                                      .center,
                                                                                                  children: <
                                                                                                      Widget>[
                                                                                                    Container(
                                                                                                      padding: EdgeInsets
                                                                                                          .symmetric(
                                                                                                          vertical: 2,
                                                                                                          horizontal: 0),
                                                                                                      child: Text(
                                                                                                        'All Procedure',
                                                                                                        style: _1questionvalue ==
                                                                                                            -1 ||
                                                                                                            _1questionvalue ==
                                                                                                                0
                                                                                                            ? new TextStyle(
                                                                                                            fontSize: 16.0,
                                                                                                            fontWeight:
                                                                                                            FontWeight
                                                                                                                .normal,
                                                                                                            color: Colors
                                                                                                                .black)
                                                                                                            : new TextStyle(
                                                                                                            fontSize: 16.0,
                                                                                                            // fontWeight: FontWeight.bold,
                                                                                                            color: Colors
                                                                                                                .white),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ]),
                                                                                            ),
                                                                                          ]),
                                                                                      Row(
                                                                                          mainAxisAlignment:
                                                                                          MainAxisAlignment
                                                                                              .spaceEvenly,
                                                                                          children: <
                                                                                              Widget>[
                                                                                            new Radio(
                                                                                              visualDensity: const VisualDensity(
                                                                                                  horizontal: VisualDensity
                                                                                                      .minimumDensity,
                                                                                                  vertical: VisualDensity
                                                                                                      .minimumDensity),
                                                                                              value: 0,
                                                                                              groupValue: _1questionvalue,
                                                                                              onChanged: _handle1questionchanges,
                                                                                            ),
                                                                                            new Container(
                                                                                              decoration: BoxDecoration(
                                                                                                borderRadius: BorderRadius
                                                                                                    .circular(
                                                                                                    10),
                                                                                                color: _1questionvalue ==
                                                                                                    -1 ||
                                                                                                    _1questionvalue ==
                                                                                                        5
                                                                                                    ? Colors
                                                                                                    .white
                                                                                                    : Colors
                                                                                                    .teal,
                                                                                                boxShadow: [
                                                                                                  BoxShadow(
                                                                                                      spreadRadius: 1),
                                                                                                ],
                                                                                              ),
                                                                                              //    width: MediaQuery.of(context).size.height * 0.06,
                                                                                              padding: EdgeInsets
                                                                                                  .all(
                                                                                                  5.0),
                                                                                              child: Row(
                                                                                                  crossAxisAlignment:
                                                                                                  CrossAxisAlignment
                                                                                                      .start,
                                                                                                  mainAxisAlignment:
                                                                                                  MainAxisAlignment
                                                                                                      .center,
                                                                                                  children: <
                                                                                                      Widget>[
                                                                                                    Container(
                                                                                                      padding: EdgeInsets
                                                                                                          .symmetric(
                                                                                                          vertical: 2,
                                                                                                          horizontal: 0),
                                                                                                      child: Text(
                                                                                                        'Aasara Procedure',
                                                                                                        style: _1questionvalue ==
                                                                                                            -1 ||
                                                                                                            _1questionvalue ==
                                                                                                                5
                                                                                                            ? new TextStyle(
                                                                                                            fontSize: 16.0,
                                                                                                            fontWeight:
                                                                                                            FontWeight
                                                                                                                .normal,
                                                                                                            color: Colors
                                                                                                                .black)
                                                                                                            : new TextStyle(
                                                                                                            fontSize: 16.0,
                                                                                                            // fontWeight: FontWeight.bold,
                                                                                                            color: Colors
                                                                                                                .white),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ]),
                                                                                            ),
                                                                                          ]),
                                                                                    ],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Divider(),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri"  || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Container(
                                                                              padding: EdgeInsets
                                                                                  .only(
                                                                                  left: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  right: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  top: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  bottom: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.0),
                                                                              width: double
                                                                                  .infinity,
                                                                              // height: SizeConfig.blockSizeVertical * 15,
                                                                              */ /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/ /*
                                                                              child:

                                                                              PCheckboxListTile(
                                                                                title: "IP",
                                                                                value: ipboolval,
                                                                                onChanged: (
                                                                                    value) {
                                                                                  setState(() {
                                                                                    ipboolval =
                                                                                        value;
                                                                                    // sendcheckboxval = ipboolval ?"IP" : "" ;
                                                                                    print(
                                                                                        sendcheckboxval);
                                                                                  });
                                                                                }
                                                                                ,),
                                                                            ),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Divider(),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Container(
                                                                              padding: EdgeInsets
                                                                                  .only(
                                                                                  left: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  right: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  top: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  bottom: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.0),
                                                                              width: double
                                                                                  .infinity,
                                                                              // height: SizeConfig.blockSizeVertical * 15,
                                                                              */ /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/ /*
                                                                              child:

                                                                              PCheckboxListTile(
                                                                                title: "Short Term",
                                                                                value: shorttermboolval,
                                                                                onChanged: (
                                                                                    value) {
                                                                                  setState(() {
                                                                                    shorttermboolval =
                                                                                        value;
                                                                                    // sendcheckboxval = shorttermboolval ? sendcheckboxval + "," + "ST" :  sendcheckboxval + "," + "" ;
                                                                                    print(
                                                                                        sendcheckboxval);
                                                                                  });
                                                                                }
                                                                                ,),
                                                                            ),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Divider(),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Container(
                                                                              padding: EdgeInsets
                                                                                  .only(
                                                                                  left: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  right: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  top: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.005,
                                                                                  bottom: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.0),
                                                                              width: double
                                                                                  .infinity,
                                                                              // height: SizeConfig.blockSizeVertical * 15,
                                                                              */ /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/ /*
                                                                              child:

                                                                              PCheckboxListTile(
                                                                                title: "Day Care",
                                                                                value: daycareboolval,
                                                                                onChanged: (
                                                                                    value) {
                                                                                  setState(() {
                                                                                    daycareboolval =
                                                                                        value;
                                                                                    // sendcheckboxval = daycareboolval ? sendcheckboxval + "," + "DC" :  sendcheckboxval + "," + "";
                                                                                    print(
                                                                                        sendcheckboxval);
                                                                                  });
                                                                                }
                                                                                ,),
                                                                            ),
                                                                          ),


                                                                          Visibility(
                                                                            visible:
                                                                            myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ"

                                                                                ? true
                                                                                : false,
                                                                            child:
                                                                            Divider(),
                                                                          ),


                                                                        ]),
                                                                  ),
                                                                ),
                                                              ),


                                                              SizedBox(
                                                                  height: MediaQuery
                                                                      .of(context)
                                                                      .size
                                                                      .height *
                                                                      0.012),


                                                              Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                      vertical: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.010,
                                                                      horizontal: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0),
                                                                  alignment: Alignment
                                                                      .center,
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 0.0),
                                                                  child: Row(
                                                                      crossAxisAlignment: CrossAxisAlignment
                                                                          .start,
                                                                      mainAxisAlignment: MainAxisAlignment
                                                                          .end,
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          width: MediaQuery
                                                                              .of(
                                                                              context)
                                                                              .size
                                                                              .height *
                                                                              0.160,
                                                                          margin: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.020,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.020,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.003,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.003),
                                                                          decoration: BoxDecoration(
                                                                              borderRadius:
                                                                              BorderRadius
                                                                                  .circular(
                                                                                  MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.028),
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
                                                                                    Colors
                                                                                        .grey,
                                                                                    Colors
                                                                                        .grey
                                                                                  ])),
                                                                          alignment: Alignment
                                                                              .center,
                                                                          padding: const EdgeInsets
                                                                              .only(
                                                                              left: 0.0),
                                                                          // height:
                                                                          // MediaQuery.of(context).size.height * 0.070,
                                                                          child: TextButton(
                                                                            onPressed: () async {
                                                                              setState(() {
                                                                                subcategoryselectedvalue =
                                                                                null;
                                                                                procsubcategorylistMain
                                                                                    .clear();
                                                                                categoryselectedvalue =
                                                                                null;
                                                                                _1questionvalue =
                                                                                -1;
                                                                                _1questionvaluesend =
                                                                                "";
                                                                                ipboolval =
                                                                                false;
                                                                                shorttermboolval =
                                                                                false;
                                                                                daycareboolval =
                                                                                false;
                                                                              });


                                                                              // Navigator.of(context, rootNavigator: true).pop('dialog');

                                                                              // validateentriesatsubmit();
                                                                            },
                                                                            child: Text(
                                                                                "Clear",
                                                                                textAlign: TextAlign
                                                                                    .center,
                                                                                style: TextStyle(
                                                                                    color: Colors
                                                                                        .white,
                                                                                    fontSize: MediaQuery
                                                                                        .of(
                                                                                        context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026)),
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          width: MediaQuery
                                                                              .of(
                                                                              context)
                                                                              .size
                                                                              .height *
                                                                              0.160,
                                                                          margin: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.020,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.020,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.003,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.003),
                                                                          decoration: BoxDecoration(
                                                                              borderRadius:
                                                                              BorderRadius
                                                                                  .circular(
                                                                                  MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.028),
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
                                                                                    Colors
                                                                                        .blue,
                                                                                    Colors
                                                                                        .blue
                                                                                  ])),
                                                                          alignment: Alignment
                                                                              .center,
                                                                          child: TextButton(
                                                                            onPressed: () async {
                                                                              Navigator
                                                                                  .pop(
                                                                                  context,
                                                                                  "value");
                                                                              DoAPICallwithFilters();


                                                                              setState(() {
                                                                                sendcheckboxval =
                                                                                ipboolval
                                                                                    ? "IP"
                                                                                    : "";
                                                                                print(
                                                                                    sendcheckboxval);

                                                                                sendcheckboxval =
                                                                                shorttermboolval
                                                                                    ? sendcheckboxval +
                                                                                    "," +
                                                                                    "ST"
                                                                                    : sendcheckboxval +
                                                                                    "";
                                                                                print(
                                                                                    sendcheckboxval);

                                                                                sendcheckboxval =
                                                                                daycareboolval
                                                                                    ? sendcheckboxval +
                                                                                    "," +
                                                                                    "DC"
                                                                                    : sendcheckboxval +
                                                                                    "";
                                                                                print(sendcheckboxval);

                                                                                displaycasefinallistmain.clear();
                                                                                displayfinallistmainaftersearch.clear();

                                                                                loadmoreval = 0;
                                                                              });
                                                                            },
                                                                            child: Text(
                                                                                "Done",
                                                                                textAlign: TextAlign
                                                                                    .center,
                                                                                style: TextStyle(
                                                                                    color: Colors
                                                                                        .white,
                                                                                    fontSize: MediaQuery
                                                                                        .of(
                                                                                        context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026)),
                                                                          ),),
                                                                      ]
                                                                  )
                                                              ),


                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),


                                                  );
                                              }
                                          );
                                        });
                                  }


                                  */ /*  if(myschemetype == "Aarogyasri"){
                     // myselectedschemetypesend ==  "asri" ;

                     _showMultiplefilterDialog();


                     */ /* */ /*ProfileSettingsDialog(
                       proccategorylistmain: proccategorylistmain,
                       onChanged: () {
                         setState(() {

                           print("triggered");

                         });
                       },
                     );*/ /* */ /*



                   } else if (myschemetype == "Aarogya Raksha"){
                     // myselectedschemetypesend ==  "aarogya" ;
                     customalert.showBeneficiary(context, proccategorylistmain, "aarogya");
                   } else if (myschemetype == "Employee Health Scheme"){
                     // myselectedschemetypesend ==  "ehs" ;
                     customalert.showBeneficiary(context, proccategorylistmain, "ehs");
                   } else {
                     final snackBar = SnackBar(content: Text("Please Select Scheme to get Categories"), backgroundColor: Colors.deepOrange);
                     scaffoldKey.currentState?.showSnackBar(snackBar);
                   }*/ /*


                                }),


                          ),
                        ),
                      ]),*/

                        Expanded(
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.060,
                            margin: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.020,
                                right:
                                    MediaQuery.of(context).size.height * 0.017,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.005),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.010,
                                right:
                                    MediaQuery.of(context).size.height * 0.010,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.010),
                            // color: Colors.white,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: ButtonTheme(
                                      alignedDropdown: true,
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: categoryselectedvalue,
                                        iconSize: 30,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                        ),
                                        hint: Text(delegate!.selectspeciality
                                            // "Select Speciality"
                                            ),
                                        onChanged: (String? newValue) {
                                          // print(newValue);
                                          if (newValue == "ALL") {
                                            setState(() {
                                              categoryselectedvalue = newValue;
                                              subcategoryselectedvalue = null;
                                              myproceduretype = null;
                                              // searchEditTextController.text = "";
                                              searchEditTextController.text =
                                                  "";
                                              searchedtextval = "";
                                              procsubcategorylistMain.clear();
                                              displaycasefinallistmain.clear();
                                              displayfinallistmainaftersearch
                                                  .clear();
                                              loadmoreval = 0;
                                              // OrganListLanding(categoryselectedvalue);
                                              ProcedureTypeListLanding();
                                              DoAPICallwithFiltersForSearch();
                                              // progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                            });
                                          } else {
                                            setState(() {
                                              categoryselectedvalue = newValue;
                                              subcategoryselectedvalue = null;
                                              myproceduretype = null;
                                              // searchEditTextController.text = "";
                                              searchEditTextController.text =
                                                  "";
                                              searchedtextval = "";
                                              procsubcategorylistMain.clear();
                                              displaycasefinallistmain.clear();
                                              displayfinallistmainaftersearch
                                                  .clear();
                                              loadmoreval = 0;
                                              DoAPICallwithFiltersForSearch();
                                              OrganListLanding(
                                                  categoryselectedvalue!);
                                              ProcedureTypeListLanding();

                                              // progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                            });
                                          }
                                        },
                                        items: proccategorylistmain
                                                ?.map((procedurecategory) {
                                              return new DropdownMenuItem(
                                                child: new Text(
                                                  procedurecategory.name != null
                                                      ? "${procedurecategory.name}"
                                                      : "NA",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                value: procedurecategory.id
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
                        Expanded(
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.060,
                            margin: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.020,
                                right:
                                    MediaQuery.of(context).size.height * 0.017,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.005),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.010,
                                right:
                                    MediaQuery.of(context).size.height * 0.010,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.010),
                            // color: Colors.white,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: ButtonTheme(
                                      alignedDropdown: true,
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: subcategoryselectedvalue,
                                        iconSize: 30,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                        ),
                                        hint: Text(
                                            // delegate!.selectorgan
                                            delegate!.selectsubcategory
                                            // "Select Organ"
                                            ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            displaycasefinallistmain.clear();
                                            displayfinallistmainaftersearch
                                                .clear();
                                            subcategoryselectedvalue = newValue;
                                            myproceduretype = null;
                                            DoAPICallwithFiltersForSearch();

                                            // DoAPICallwithFilters();

                                            /*ProcedureCateList();
                                          categoryselectedvalue = null;
                                          subcategoryselectedvalue = null;
                                          procsubcategorylistMain.clear();
                                          _1questionvalue = -1;
                                          ipboolval = false;
                                          shorttermboolval = false;
                                          daycareboolval = false;


                                          if (newValue == "Aarogyasri" ) {
                                            myselectedschemetypesend == "asri";
                                          }
                                          else if (newValue == "ఆరోగ్యశ్రీ" ) {
                                            myselectedschemetypesend == "asri";
                                          }
                                          else
                                          if (newValue == "Aarogya Raksha") {
                                            myselectedschemetypesend == "aarogya";
                                          } else {
                                            myselectedschemetypesend == "ehs";
                                          }*/

                                            // print(myschemetype);
                                          });
                                        },
                                        items: procsubcategorylistMain
                                                ?.map((proceduresubcategory) {
                                              String slocname =
                                                  proceduresubcategory.id!;
                                              // print(slocname);
                                              return new DropdownMenuItem(
                                                child: new Text(
                                                  proceduresubcategory.name !=
                                                          null
                                                      ? "${proceduresubcategory.name}"
                                                      : "Category Name",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                value: proceduresubcategory.id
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
                        Expanded(
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.060,
                            margin: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.020,
                                right:
                                    MediaQuery.of(context).size.height * 0.017,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.005),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.010,
                                right:
                                    MediaQuery.of(context).size.height * 0.010,
                                top: MediaQuery.of(context).size.height * 0.010,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.010),
                            // color: Colors.white,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: ButtonTheme(
                                      alignedDropdown: true,
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: myproceduretype,
                                        iconSize: 30,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                        ),
                                        hint: Text(delegate!.selecttype
                                            // "Select Type"
                                            ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            myproceduretype = newValue;
                                            displaycasefinallistmain.clear();
                                            displayfinallistmainaftersearch
                                                .clear();
                                            DoAPICallwithFiltersForSearch();

                                            // DoAPICallwithFilters();
                                            // ProcedureCateList();

                                            /* categoryselectedvalue = null;
                                            subcategoryselectedvalue = null;
                                            procsubcategorylistMain.clear();
                                            _1questionvalue = -1;
                                            ipboolval = false;
                                            shorttermboolval = false;
                                            daycareboolval = false;


                                            if (newValue == "Aarogyasri" ) {
                                              myselectedschemetypesend == "asri";
                                            }
                                            else if (newValue == "ఆరోగ్యశ్రీ" ) {
                                              myselectedschemetypesend == "asri";
                                            }
                                            else
                                            if (newValue == "Aarogya Raksha") {
                                              myselectedschemetypesend == "aarogya";
                                            } else {
                                              myselectedschemetypesend == "ehs";
                                            }*/

                                            // print(myschemetype);
                                          });
                                        },
                                        items: proctypelistmain
                                                ?.map((proceduretype) {
                                              return new DropdownMenuItem(
                                                child: new Text(
                                                  proceduretype.name != null
                                                      ? "${proceduretype.name}"
                                                      : "NA",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                value:
                                                    proceduretype.id.toString(),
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
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              categoryselectedvalue = null;
                              subcategoryselectedvalue = null;
                              procsubcategorylistMain.clear();
                              proctypelistmain.clear();
                              displayfinallistmainaftersearch.clear();
                              searchEditTextController.text = "";
                              searchedtextval = "";
                            });
                          },
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.045,
                            margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.320,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.020,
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
                      ]),
                ),

                /* Visibility(
                  visible:
                  displayfinallistmainaftersearch.length > 0 ? true : false,
                  child:*/

                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.height * 0.007,
                      vertical: 0.0),
                  child: Card(
                    child: Container(
                      child: TextFormField(
                        autofocus: false,
                        controller: searchEditTextController,
                        // inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9 ]'))],
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp('[a-zA-Z0-9. ]'))
                        ],
                        keyboardType: TextInputType.text,
                        onChanged: (value) async {
                          // print('First text field: $value');

                          /*if (value.length >= 3 || value.length == 0) {
                              filterSearchResults(value);
                            }*/

                          setState(() {
                            searchedtextval = value;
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
                              vertical:
                                  MediaQuery.of(context).size.height * 0.016),
                          hintText: delegate!.Onlysearch,
                          // border: InputBorder.none,

                          /*  prefixIcon: IconButton(
                              onPressed: () async {

                                if(searchedtextval.length >= 2){
                                  DoAPICallwithFiltersForSearch();
                                }else{
                                  final snackBar = SnackBar(content: Text("Please enter mininum Text"),
                                      backgroundColor: Colors.deepOrange);
                                  scaffoldKey.currentState?.showSnackBar(snackBar);
                                }

                                DoAPICallwithFiltersForSearch();

                              }, icon: Icon(Icons.search,  color: Color(0xFFB7E2FF))
                          ),*/

                          suffixIcon: IconButton(
                              onPressed: () async {
                                if (searchedtextval.length >= 2) {
                                  loadmoreval = 0;
                                  displaycasefinallistmain.clear();
                                  displayfinallistmainaftersearch.clear();
                                  DoAPICallwithFiltersForSearch();
                                } else {
                                  // final snackBar = SnackBar(
                                  //     content:
                                  //         Text("Please enter mininum Text"),
                                  //     backgroundColor: Colors.deepOrange);
                                  // // scaffoldKey.currentState?.showSnackBar(snackBar);
                                  // if (scaffoldKey.currentContext != null) {
                                  //   ScaffoldMessenger.of(
                                  //           scaffoldKey.currentContext!)
                                  //       .showSnackBar(snackBar);
                                  // }
                                  showSnackBarMessage(
                                      "Please enter mininum Text", true);
                                }
                              },
                              icon:
                                  Icon(Icons.search, color: Color(0xFFB7E2FF))),
                        ),
                      ),
                    ),
                  ),
                ),

                // ),

                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.height * 0.004,
                      vertical: MediaQuery.of(context).size.height * 0.00),
                  color: Colors.white,
                  child: /* Card(
              elevation: 0.0,
              color: Colors.blue[100],
              child:*/

                      Container(
                    child: Column(
                      children: <Widget>[
                        ListView.builder(
                          physics: ScrollPhysics(),
                          // physics: const AlwaysScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: displayfinallistmainaftersearch.length,
                          itemBuilder: (BuildContext context, int index) {
                            ProcedureList getdetails =
                                displayfinallistmainaftersearch[index];

                            return Padding(
                              padding: (isExpand)
                                  ? EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.012,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                    )
                                  : EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.012,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      top: MediaQuery.of(context).size.height *
                                          0.0,
                                    ),
                              child: Container(
                                decoration: BoxDecoration(
                                    color: state[index] ?? false
                                        ? Colors.white
                                        : Color(0xFFEFF7FF),
                                    borderRadius: (!isExpand)
                                        ? BorderRadius.all(Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.008))
                                        : BorderRadius.all(Radius.circular(
                                            MediaQuery.of(context).size.height *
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
                                        getdetails.procedureName!,
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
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
                                    Padding(
                                      padding: const EdgeInsets.all(0.0),
                                      child: InkWell(
                                        onTap: () {},
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(4)),
                                              border: Border.all(
                                                  color: Colors.black38)),
                                          child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005),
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
                                                          delegate!.category,
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF2169B2),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.024),
                                                        ),
                                                        Text(
                                                          getdetails.category !=
                                                                  null
                                                              ? getdetails
                                                                  .category!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black45,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018),
                                                        ),
                                                      ]),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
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
                                                          delegate!.subcategory,
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF2169B2),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.024),
                                                        ),
                                                        Text(
                                                          getdetails.subCategory !=
                                                                  null
                                                              ? getdetails
                                                                  .subCategory!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.018),
                                                        ),
                                                      ]),
                                                ),

                                                /*  Row(
                                                      mainAxisSize: MainAxisSize.max,
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: <Widget>[


                                                        Expanded(

                                                          flex: 3,
                                                          child:
                                                          Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.0),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment.centerLeft,
                                                                    end: Alignment.centerRight,
                                                                    stops: [
                                                                      0.5,
                                                                      0.9
                                                                    ],
                                                                    colors: [
                                                                      Colors.blue,
                                                                      Colors.blue
                                                                    ])),
                                                            alignment: Alignment.center,
                                                            margin: EdgeInsets.only(
                                                              left: MediaQuery.of(context).size.height * 0.00,
                                                              top: MediaQuery.of(context).size.height * 0.040,
                                                            ),
                                                            padding:  EdgeInsets.only(
                                                              left: MediaQuery.of(context).size.height * 0.00,),
                                                            // height:
                                                            // MediaQuery.of(context).size.height * 0.070,
                                                            child: TextButton(
                                                              onPressed: () async {
                                                                // validateentriesatsubmit();
                                                              },
                                                              child: Text("Save as Draft",
                                                                  textAlign: TextAlign.center,
                                                                  style: TextStyle(
                                                                      color: Colors.white,
                                                                      fontSize: MediaQuery.of(context).size.height * 0.026)),
                                                            ),
                                                          ),


                                                        ),






                                                        Expanded(
                                                          flex: 3,
                                                          child:
                                                          Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.0),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment.centerLeft,
                                                                    end: Alignment.centerRight,
                                                                    stops: [
                                                                      0.5,
                                                                      0.9
                                                                    ],
                                                                    colors: [
                                                                      Color(0xff025877),
                                                                      Color(0xff025877)
                                                                    ])),
                                                            alignment: Alignment.center,
                                                            margin: EdgeInsets.only(
                                                              left: MediaQuery.of(context).size.height * 0.00,
                                                              top: MediaQuery.of(context).size.height * 0.040,
                                                            ),
                                                            padding:  EdgeInsets.only(
                                                              left: MediaQuery.of(context).size.height * 0.00,),
                                                            // height:
                                                            // MediaQuery.of(context).size.height * 0.070,
                                                            child: TextButton(
                                                              onPressed: () async {
                                                                // validateentriesatsubmit();
                                                              },
                                                              child: Text("Initiate MR",
                                                                  textAlign: TextAlign.center,
                                                                  style: TextStyle(
                                                                      color: Colors.white,
                                                                      fontSize: MediaQuery.of(context).size.height * 0.026)),
                                                            ),
                                                          ),


                                                        ),


                                                      ]
                                                  ),*/

                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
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
                                                              .packageamount,
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF2169B2),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getdetails.packageAmount !=
                                                                  null
                                                              ? getdetails
                                                                  .packageAmount!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black45,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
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
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.005,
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
                                                          delegate!
                                                              .aasaraamount,
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF2169B2),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getdetails.aasaraAmount !=
                                                                  null
                                                              ? getdetails
                                                                  .aasaraAmount!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black45,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // ),

                Visibility(
                  visible:
                      displayfinallistmainaftersearch.length > 8 ? true : false,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          width: MediaQuery.of(context).size.height * 0.240,
                          height: MediaQuery.of(context).size.height * 0.070,
                          margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.00,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.003,
                              top: MediaQuery.of(context).size.height * 0.003),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context).size.height * 0.015),
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: [
                                    0.5,
                                    0.9
                                  ],
                                  colors: [
                                    Color(0xff025877),
                                    Color(0xff025877),
                                  ])),
                          alignment: Alignment.center,
                          child: TextButton(
                            onPressed: () async {
                              loadmoreval = loadmoreval + 1;
                              DoAPICallwithFiltersForSearch();
                              // DoAPICallwithFilters();
                            },
                            child: Text("Load More",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.026)),
                          ),
                        ),
                      ]),
                ),
              ],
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
      // print(selected);
    });
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      displayfinallistmainaftersearch.clear();

      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        if (myschemetype == null ||
            myschemetype == "Aarogyasri" ||
            myschemetype == "ఆరోగ్యశ్రీ") {
          var user = await apiService.getProcedurelist("asri");

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage("Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        } else if (myschemetype == "Aarogya Raksha") {
          var user = await apiService.getProcedurelist("aarogya");

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(" Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        } else {
          var user = await apiService.getProcedurelist("ehs");

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(" Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        }

        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        // final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("No Internet Connectivity", false);
      }
    });
  }

  void ProcedureCateList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (myschemetype == null ||
            myschemetype == "Aarogyasri" ||
            myschemetype == "ఆరోగ్యశ్రీ") {
          var user = await apiService.ProcedureCategoryList("asri");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(" Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });
        } else if (myschemetype == "Aarogya Raksha") {
          var user = await apiService.ProcedureCategoryList("aarogya");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(" Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });
        } else {
          var user = await apiService.ProcedureCategoryList("ehs");
          try {
            if (user.getprocedurecategorylist.isEmpty) {
              setState(() {
                proccategorylistmain = user.getprocedurecategorylist;
              });
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(" Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
          }
          setState(() {
            proccategorylistmain = user.getprocedurecategorylist;
          });
        }
      } else {
        // final snackBar = SnackBar(content: Text("no internet"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("no internet", false);
      }
    });
  }

  void GetSubCategory(String categorycodeval) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (myschemetype == null ||
            myschemetype == "Aarogyasri" ||
            myschemetype == "ఆరోగ్యశ్రీ") {
          var user = await apiService.GetProcedureSubCategoryList(
              "asri", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {
              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

              /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: ErrorMessage ?? "null", toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });

          /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();
        } else if (myschemetype == "Aarogya Raksha") {
          var user = await apiService.GetProcedureSubCategoryList(
              "aarogya", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {
              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

              /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: ErrorMessage ?? "null", toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });

          /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();
        } else {
          var user = await apiService.GetProcedureSubCategoryList(
              "ehs", categorycodeval);
          try {
            if (user.getproceduresubcategorylist.isEmpty) {
              _setState!(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });

              /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              Fluttertoast.showToast(
                  msg: ErrorMessage ?? "null", toastLength: Toast.LENGTH_LONG);
            }
          }

          _setState!(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
          });

          /* setState(() {
            procsubcategorylistMain = user.getproceduresubcategorylist;
            print(procsubcategorylistMain);

          });*/

          progressDialog?.dismiss();
        }
      } else {
        progressDialog?.dismiss();

        Fluttertoast.showToast(
            msg: 'No Internet Connectivity', toastLength: Toast.LENGTH_LONG);
      }
    });
  }

  void DoAPICallwithFilters() {
    /*displayfinallistmainaftersearch.clear();
    displaycasefinallistmain.clear();*/

    connectivityservice.checkconnectivity().then((intenet) async {
      // print(myschemetype);
      // print(categoryselectedvalue);
      // print(subcategoryselectedvalue);
      // print(_1questionvaluesend);
      // print(sendcheckboxval);

      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        if (myschemetype == "Aarogyasri" || myschemetype == "ఆరోగ్యశ్రీ") {
          var user = await apiService.getProcedurelistwithfilters(
            "asri",
            "$loadmoreval",
            categoryselectedvalue ?? "",
            subcategoryselectedvalue ?? "",
            myproceduretype ?? "",
            sendcheckboxval,
          );

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage("Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }

            setState(() {
              displayfinallistmainaftersearch.clear();
              displaycasefinallistmain.clear();
            });
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        } else if (myschemetype == "Aarogya Raksha") {
          var user = await apiService.getProcedurelistwithfilters(
            "aarogya",
            "$loadmoreval",
            categoryselectedvalue ?? "",
            subcategoryselectedvalue ?? "",
            _1questionvaluesend ?? "",
            sendcheckboxval,
          );

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage("Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
            setState(() {
              displayfinallistmainaftersearch.clear();
              displaycasefinallistmain.clear();
            });
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        } else {
          var user = await apiService.getProcedurelistwithfilters(
            "ehs",
            "$loadmoreval",
            categoryselectedvalue ?? "",
            subcategoryselectedvalue ?? "",
            _1questionvaluesend ?? "",
            sendcheckboxval,
          );

          try {
            if (user.getprocedurereslist.isEmpty) {
              setState(() {
                getprocedurelist = user.getprocedurereslist;
                for (int i = 0; i < getprocedurelist.length; i++) {
                  displayfinallistmainaftersearch.add(getprocedurelist[i]);
                }
              });
              progressDialog?.dismiss();
              // final snackBar = SnackBar(content: Text(" Data Found"));
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage("Data Found", false);
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();
              // final snackBar = SnackBar(
              //     content: Text(errormessage),
              //     backgroundColor: Colors.deepOrange);
              // scaffoldKey.currentState?.showSnackBar(snackBar);
              showSnackBarMessage(errormessage, true);
            }
            setState(() {
              displayfinallistmainaftersearch.clear();
              displaycasefinallistmain.clear();
            });
          }

          setState(() {
            getprocedurelist = user.getprocedurereslist;
            for (int i = 0; i < getprocedurelist.length; i++) {
              displayfinallistmainaftersearch.add(getprocedurelist[i]);
            }
          });

          progressDialog?.dismiss();
        }

        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        // final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("No Internet Connectivity", false);
      }
    });
  }

// For New Search Service
  void DoAPICallwithFiltersForSearch() {
    /*displayfinallistmainaftersearch.clear();
    displaycasefinallistmain.clear();*/

    connectivityservice.checkconnectivity().then((intenet) async {
      // print(myschemetype);
      // print(categoryselectedvalue);
      // print(subcategoryselectedvalue);
      // print(_1questionvaluesend);
      // print(sendcheckboxval);

      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getProcedurelistwithfiltersLan(
          "asri",
          "$loadmoreval",
          categoryselectedvalue ?? "",
          subcategoryselectedvalue ?? "",
          myproceduretype ?? "",
          searchedtextval.length < 2 ? "" : searchedtextval,
        );

        try {
          if (user.getprocedurereslist.isNotEmpty) {
            setState(() {
              // displayfinallistmainaftersearch = user.getprocedurereslist;
              getprocedurelist = user.getprocedurereslist;
              for (int i = 0; i < getprocedurelist.length; i++) {
                displayfinallistmainaftersearch.add(getprocedurelist[i]);
              }
            });
            progressDialog?.dismiss();
            // final snackBar = SnackBar(content: Text(" Data Found"));
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage("Data Found", false);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (user.error == "invalid_token") {
            progressDialog?.dismiss();
            customalert.showError(context);
          }
          if (errormessage!.isNotEmpty) {
            progressDialog?.dismiss();
            // final snackBar = SnackBar(
            //     content: Text(errormessage),
            //     backgroundColor: Colors.deepOrange);
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage(errormessage, true);
          }
          setState(() {
            displayfinallistmainaftersearch.clear();
            displaycasefinallistmain.clear();
          });
        }
        // setState(() {
        //   displayfinallistmainaftersearch = user.getprocedurereslist;
        //   /* getprocedurelist = user.getprocedurereslist;
        //   for (int i = 0; i < getprocedurelist.length; i++) {
        //     displayfinallistmainaftersearch.add(getprocedurelist[i]);
        //   }*/
        // });
        progressDialog?.dismiss();
        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        // final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("No Internet Connectivity", false);
      }
    });
  }

  // For New Speciality Service
  void ProcedureCateListLanding() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.ProcedureCategoryListLan("asri");
        try {
          if (user.getprocedurecategorylist.isEmpty) {
            setState(() {
              proccategorylistmain = user.getprocedurecategorylist;
            });
            // final snackBar = SnackBar(content: Text(" Data Found"));
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage("Data Found", false);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.error;
          if (errormessage!.isNotEmpty) {
            // final snackBar = SnackBar(
            //     content: Text(errormessage),
            //     backgroundColor: Colors.deepOrange);
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage(errormessage, true);
          }
        }
        setState(() {
          proccategorylistmain = user.getprocedurecategorylist;
        });
      } else {
        // final snackBar = SnackBar(content: Text("no internet"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("no internet", false);
      }
    });
  }

  // For New Organ Service
  void OrganListLanding(String categorycodeval) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.GetProcedureSubCategoryListLan(
            "asri", categorycodeval);
        try {
          if (user.getproceduresubcategorylist.isNotEmpty) {
            setState(() {
              procsubcategorylistMain = user.getproceduresubcategorylist;
            //   DoAPICallwithFiltersForSearch();
              // DoAPICallwithFilters();
            });

            /* setState(() {
                procsubcategorylistMain = user.getproceduresubcategorylist;
              });*/

            // progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: 'Data Found', toastLength: Toast.LENGTH_LONG);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage!.isNotEmpty) {
            // progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: ErrorMessage ?? "null", toastLength: Toast.LENGTH_LONG);
          }
        }

        // setState(() {
        //   procsubcategorylistMain = user.getproceduresubcategorylist;
          // DoAPICallwithFiltersForSearch();
          // DoAPICallwithFilters();
        // });

        // progressDialog?.dismiss();
      } else {
        // final snackBar = SnackBar(content: Text("no internet"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("no internet", false);
      }
    });
  }

  // For New Procedure Type Service
  void ProcedureTypeListLanding() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.ProcedureTypeListLan("asri");
        try {
          if (user.getprocedurecategorylist.isNotEmpty) {
            setState(() {
              proctypelistmain = user.getprocedurecategorylist;
            });
            // final snackBar = SnackBar(content: Text(" Data Found"));
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage("Data Found", false);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage!.isNotEmpty) {
            // final snackBar = SnackBar(
            //     content: Text(errormessage),
            //     backgroundColor: Colors.deepOrange);
            // scaffoldKey.currentState?.showSnackBar(snackBar);
            showSnackBarMessage(errormessage, true);
          }
        }
        // setState(() {
        //   proctypelistmain = user.getprocedurecategorylist;
        // });
      } else {
        // final snackBar = SnackBar(content: Text("no internet"));
        // scaffoldKey.currentState?.showSnackBar(snackBar);
        showSnackBarMessage("no internet", false);
      }
    });
  }
}
