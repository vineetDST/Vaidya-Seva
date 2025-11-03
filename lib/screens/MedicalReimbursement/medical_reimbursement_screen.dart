import 'package:ysraarogyasri_app/models/get_mronlinedetails.dart';
import 'package:ysraarogyasri_app/models/get_online_familydetailslist.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class MedicalReimbursementScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _MedicalReimbursementScreenState createState() =>
      _MedicalReimbursementScreenState();
}

class _MedicalReimbursementScreenState
    extends State<MedicalReimbursementScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  TextEditingController MrNumberEditTextController = TextEditingController();

  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  ExceptionHandle excep = ExceptionHandle();
  ProgressDialog? progressDialog;
  List<GetOnlineFamilyDetails> onlinefamilydetailslistmain = [];
  GetOnlineFamilyDetails onlinefamilydetailslist = new GetOnlineFamilyDetails();
  List<GetMrOnlineDetails> getmronlinedetailsmainlist = [];
  GetMrOnlineDetails getmronlinedetailslist = new GetMrOnlineDetails();

  String? mymodetype;
  String? myselectedfamilymember;
  List ModeTypeList = [
    "Online",
    "Offline",
  ];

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
    SizeConfig().init(context);
    FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Medical Reimbursement"),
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
      body: Column(
        children: <Widget>[
          Container(
            // color:Colors.grey.shade300,
            height: mymodetype == null
                ? SizeConfig.blockSizeVertical * 15
                : SizeConfig.blockSizeVertical * 22,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              border: Border.all(
                color: Colors.grey.shade300,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft:
                    Radius.circular(MediaQuery.of(context).size.height * 0.020),
                bottomRight:
                    Radius.circular(MediaQuery.of(context).size.height * 0.020),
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        height: SizeConfig.blockSizeVertical * 7,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.065,
                            right: MediaQuery.of(context).size.height * 0.065,
                            top: MediaQuery.of(context).size.height * 0.005,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue[100]!,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                spreadRadius: 1,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.015,
                              right: MediaQuery.of(context).size.height * 0.015,
                              top: MediaQuery.of(context).size.height * 0.005),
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
                                      value: mymodetype,
                                      iconSize:
                                          MediaQuery.of(context).size.height *
                                              0.045,
                                      icon: (null),
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.022,
                                      ),
                                      hint: Text(
                                        'Select Mode Type',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          MrNumberEditTextController.clear();
                                          onlinefamilydetailslistmain.clear();
                                          getmronlinedetailsmainlist.clear();
                                          myselectedfamilymember = null;
                                          mymodetype = newValue;
                                          if (newValue == "Online") {
                                            DoAPICall();
                                          }
                                          /*getmronlinedetailsmainlist.clear();
                                            print(mycardtype);*/
                                        });
                                      },
                                      items: ModeTypeList?.map((item) {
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
                      Visibility(
                        visible: mymodetype == "Online" ? true : false,
                        child: Container(
                          height: SizeConfig.blockSizeVertical * 7,
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue[100]!,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  spreadRadius: 1,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.015,
                                right:
                                    MediaQuery.of(context).size.height * 0.015,
                                top:
                                    MediaQuery.of(context).size.height * 0.005),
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
                                        value: myselectedfamilymember,
                                        iconSize:
                                            MediaQuery.of(context).size.height *
                                                0.040,
                                        // icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.022,
                                        ),
                                        hint: Text(
                                          'Select Enroll Name',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            myselectedfamilymember = newValue;
                                            // myselectedspeciality = null;
                                            // DoAPICall();
                                            print(myselectedfamilymember);
                                          });
                                        },
                                        items: onlinefamilydetailslistmain?.map(
                                                (onlinefamilydetailslist) {
                                              String slocname =
                                                  onlinefamilydetailslist
                                                      .patientName!;
                                              print(slocname);
                                              return new DropdownMenuItem(
                                                child: new Text(
                                                  onlinefamilydetailslist
                                                              .patientName !=
                                                          null
                                                      ? "${onlinefamilydetailslist.patientName}"
                                                      : "Patient Name",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                value: onlinefamilydetailslist
                                                    .patientName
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
                      Visibility(
                        visible: mymodetype == "Offline" ? true : false,
                        child: Container(
                          height: SizeConfig.blockSizeVertical * 7,
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue[100]!,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  spreadRadius: 1,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.015,
                                right:
                                    MediaQuery.of(context).size.height * 0.015,
                                top:
                                    MediaQuery.of(context).size.height * 0.005),
                            // color: Colors.white,
                            child: new TextFormField(
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(15),
                                FilteringTextInputFormatter.allow(
                                    RegExp('[a-zA-Z0-9/]')),
                              ],
                              textCapitalization: TextCapitalization.characters,
                              controller: MrNumberEditTextController,
                              style: TextStyle(color: Colors.black54),
                              keyboardType: TextInputType.text,
                              /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                              validator: (input) => input!.length < 3
                                  ? "Card Number should be more than 3 characters"
                                  : null,
                              // obscureText: hidePassword,
                              decoration: new InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Enter MR Number",
                                hintStyle: TextStyle(color: Colors.black45),
                                /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        height: SizeConfig.blockSizeVertical * 7,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.135,
                            right: MediaQuery.of(context).size.height * 0.135,
                            top: MediaQuery.of(context).size.height * 0.005,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: [
                                    0.5,
                                    0.9
                                  ],
                                  colors: [
                                    Colors.blue[900]!,
                                    Colors.blue[900]!
                                  ])),
                          child: TextButton(
                            /* padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 80),*/
                            onPressed: () {
                              DoAPICallforMRDetailsForOnlineandOffline();
                            },
                            child: Text(
                              "Get MR Details",
                              style: TextStyle(color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                            style: TextButton.styleFrom(
                              shape: StadiumBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                /* SizedBox(
                  height: SizeConfig.blockSizeVertical * 1,
                ),*/
              ],
            ),
          ),
          getmronlinedetailsmainlist.isEmpty ||
                  getmronlinedetailsmainlist == null
              ? Container()
              :
              // Center(child: Text(getmronlinedetailsmainlist.length.toString())),
              Expanded(
                  child: ListView.builder(
                    physics: ScrollPhysics(),
                    // physics: const AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: getmronlinedetailsmainlist.length,
                    itemBuilder: (BuildContext context, int index) {
                      getmronlinedetailslist =
                          getmronlinedetailsmainlist[index];

                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.height * 0.001,
                            vertical:
                                MediaQuery.of(context).size.height * 0.00),
                        color: Colors.white,
                        child: Card(
                          color: Colors.blueGrey[50],
                          child: Container(
                            padding: EdgeInsets.only(
                                left:
                                    MediaQuery.of(context).size.height * 0.006,
                                right:
                                    MediaQuery.of(context).size.height * 0.006,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.006,
                                top:
                                    MediaQuery.of(context).size.height * 0.006),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.010,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.010,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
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
                                        color: Colors.black26,
                                        width:
                                            MediaQuery.of(context).size.height *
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
                                                    0.005),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    "MR ID : ",
                                                    style: TextStyle(
                                                        color: Colors.blue[900],
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  Text(
                                                      getmronlinedetailslist
                                                                  .mrId !=
                                                              null
                                                          ? getmronlinedetailslist
                                                              .mrId!
                                                          : "MR No",
                                                      style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022),
                                                      overflow: TextOverflow
                                                          .ellipsis),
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
                                                    0.005),
                                            child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    "Patient Name : ",
                                                    style: TextStyle(
                                                        color: Colors.blue,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                  ),
                                                  Text(
                                                    getmronlinedetailslist
                                                                .patientName !=
                                                            null
                                                        ? getmronlinedetailslist
                                                            .patientName!
                                                        : "NA",
                                                    style: TextStyle(
                                                        color: Colors.black87,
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
                                                    0.00),
                                            child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    "Hospital Name : ",
                                                    style: TextStyle(
                                                        color: Colors.blue,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                  ),
                                                  Text(
                                                    getmronlinedetailslist
                                                                .hospName !=
                                                            null
                                                        ? getmronlinedetailslist
                                                            .hospName!
                                                        : "NA",
                                                    style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                  ),
                                                ]),
                                          ),
                                          Container(
                                            margin: EdgeInsets.symmetric(
                                                vertical: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.005,
                                                horizontal:
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.0),
                                            alignment: Alignment.center,
                                            padding: const EdgeInsets.only(
                                                left: 0.0),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Column(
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
                                                          "Employee ID : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getmronlinedetailslist
                                                                      .employeeId !=
                                                                  null
                                                              ? getmronlinedetailslist
                                                                  .employeeId!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          "Date : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getmronlinedetailslist
                                                                      .crtDate !=
                                                                  null
                                                              ? getmronlinedetailslist
                                                                  .crtDate!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                      ]),
                                                  Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: <Widget>[
                                                        Text(
                                                          "Health Card NO : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getmronlinedetailslist
                                                                      .cardNumber !=
                                                                  null
                                                              ? getmronlinedetailslist
                                                                  .cardNumber!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          "DOA : ",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getmronlinedetailslist
                                                                      .doa !=
                                                                  null
                                                              ? getmronlinedetailslist
                                                                  .doa!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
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
                      );
                    },
                  ),
                ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        unselectedItemColor: Colors.white,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/hospital_1.svg",
                width: MediaQuery.of(context).size.height * 0.040),
            label: 'Hospitals',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/telephone1.svg",
                width: MediaQuery.of(context).size.height * 0.040),
            label: 'Help Line',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/blood-bank1.svg",
                width: MediaQuery.of(context).size.height * 0.040),
            label: 'Near By',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        onTap: _onItemTapped,
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("Hospitals"),
          ),
          (Route route) => false,
        );
      } else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("104"),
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
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      // Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      print(selected);
    });
  }

  void DoAPICall() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (mymodetype != null && mymodetype == "Online") {
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user =
              await apiService.getOnlineFamilyDetailsDetailslist(useridValue);

          try {
            if (user.getonlinefamilydetailsmainlist.isEmpty) {
              setState(() {
                onlinefamilydetailslistmain =
                    user.getonlinefamilydetailsmainlist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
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
            onlinefamilydetailslistmain = user.getonlinefamilydetailsmainlist;
          });
          progressDialog?.dismiss();

          // Fluttertoast.showToast(msg: "Dr YSR Aarogyasri Scheme Case List", toastLength: Toast.LENGTH_SHORT);
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Invalid Mode Type", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforMRDetailsForOnlineandOffline() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        getmronlinedetailsmainlist.clear();
        if (mymodetype == null) {
          final snackBar = SnackBar(content: Text("Please Select Mode Type"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (mymodetype == "Online" && myselectedfamilymember == null) {
          final snackBar = SnackBar(content: Text("Please Select Enroll Name"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (mymodetype == "Online" && myselectedfamilymember != null) {
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getOnlineMRDetailslist(
              myselectedfamilymember!, useridValue);

          try {
            if (user.getmronlinedetailsmainlist.isEmpty) {
              setState(() {
                getmronlinedetailsmainlist = user.getmronlinedetailsmainlist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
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
            getmronlinedetailsmainlist = user.getmronlinedetailsmainlist;
          });
          progressDialog?.dismiss();
        } else if (mymodetype == "Offline" &&
            MrNumberEditTextController.text == "") {
          final snackBar = SnackBar(content: Text("Please Enter MR Number"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getOfflineMRDetailslist(
              MrNumberEditTextController.text, useridValue);

          try {
            if (user.getmronlinedetailsmainlist.isEmpty) {
              setState(() {
                getmronlinedetailsmainlist = user.getmronlinedetailsmainlist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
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
            getmronlinedetailsmainlist = user.getmronlinedetailsmainlist;
          });
          progressDialog?.dismiss();
          // Fluttertoast.showToast(msg: "Dr YSR Aarogyasri Scheme Case List", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
