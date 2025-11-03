import 'package:flutter/services.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:ysraarogyasri_app/models/getcasefinallist.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fluttertoast/fluttertoast.dart';

class CaseSearchScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _CaseSearchScreenState createState() => _CaseSearchScreenState();
}

class _CaseSearchScreenState extends State<CaseSearchScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CaseNumberEditTextController = TextEditingController();
  List<GetCaseFinalList> displaycasefinallistmain = [];
  GetCaseFinalList discasedisplayfinallist = new GetCaseFinalList();
  ExceptionHandle excep = ExceptionHandle();

  List CaseTypeList = [
    "EHS",
    "WJHS",
  ];
  String? mycasetype;
  ProgressDialog? progressDialog;

  @override
  void initState() {
    super.initState();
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
    SizeConfig().init(context);
    FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Case Search"),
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
            height: SizeConfig.blockSizeVertical * 24,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/banner_dropdown.png"),
                    fit: BoxFit.cover)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      SizedBox(height: SizeConfig.blockSizeVertical * 2),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context).size.height * 0.012),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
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
                                        value: mycasetype,
                                        iconSize:
                                            MediaQuery.of(context).size.height *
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
                                          'Select Scheme',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            displaycasefinallistmain.clear();
                                            CaseNumberEditTextController
                                                .clear();
                                            mycasetype = newValue;
                                            // print(mycasetype);
                                          });
                                        },
                                        items: CaseTypeList?.map((item) {
                                              return new DropdownMenuItem(
                                                child: new Text(
                                                  item,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context).size.height * 0.012),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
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
                                    RegExp('[a-zA-Z0-9]'))
                              ],
                              textCapitalization: TextCapitalization.characters,
                              controller: CaseNumberEditTextController,
                              style: TextStyle(color: Colors.black54),
                              keyboardType: TextInputType.emailAddress,
                              /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                              validator: (input) => input!.length < 3
                                  ? "Case Number should be more than 3 characters"
                                  : null,
                              // obscureText: hidePassword,
                              decoration: new InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Enter Case Number",
                                hintStyle: TextStyle(color: Colors.black45),
                                /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.135,
                              right: MediaQuery.of(context).size.height * 0.135,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.012),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    stops: [
                                      0.5,
                                      0.9
                                    ],
                                    colors: [
                                      Colors.blue[900] ?? Colors.blue,
                                      Colors.blue[300] ?? Colors.blue
                                    ])),
                            child: TextButton(
                                /* padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 80),*/
                                onPressed: () {
                                  DoAPICall();
                                  progressDialog?.showMaterial(
                                      title: "Loading Data",
                                      message: "Please wait");
                                },
                                child: Text(
                                  "GET STATUS",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: TextButton.styleFrom(
                                  shape: const StadiumBorder(),
                                )),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: SizeConfig.blockSizeVertical * 1,
                ),
              ],
            ),
          ),
          displaycasefinallistmain.isEmpty || displaycasefinallistmain == null
              ? Container()
              :

              // Center(child: Text(displaycasefinallistmain.length.toString())),

              Expanded(
                  child: ListView.builder(
                    physics: ScrollPhysics(),
                    // physics: const AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: displaycasefinallistmain.length,
                    itemBuilder: (BuildContext context, int index) {
                      discasedisplayfinallist = displaycasefinallistmain[index];

                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.height * 0.006,
                            vertical:
                                MediaQuery.of(context).size.height * 0.003),
                        color: Colors.white,
                        child: Card(
                          color: Colors.blueGrey[50],
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.height * 0.009,
                                vertical:
                                    MediaQuery.of(context).size.height * 0.009),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  "Case Id : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.caseId != null
                                      ? discasedisplayfinallist.caseId!
                                      : "Case Id",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Name : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.name != null
                                      ? discasedisplayfinallist.name!
                                      : "Name",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Health Card Number : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.healthCardNumber !=
                                          null
                                      ? discasedisplayfinallist
                                          .healthCardNumber!
                                      : "Health Card Number",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Hospital Name : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.hospName != null
                                      ? discasedisplayfinallist.hospName!
                                      : "Hospital Name",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Status : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.caseStatus != null
                                      ? discasedisplayfinallist.caseStatus!
                                      : "Status",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Speciality : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.speciality != null
                                      ? discasedisplayfinallist.speciality!
                                      : "Speciality",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Procedure : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.procedureName != null
                                      ? discasedisplayfinallist.procedureName!
                                      : "Procedure",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 0.5),
                                Text(
                                  "Last Updated Date : ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021,
                                      color: Colors.black87),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  discasedisplayfinallist.lastUpdatedDate !=
                                          null
                                      ? discasedisplayfinallist.lastUpdatedDate!
                                      : "Last Updated Date",
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.021),
                                  overflow: TextOverflow.ellipsis,
                                ),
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
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        unselectedItemColor: Colors.white,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/hospital_1.svg",
                  width: MediaQuery.of(context).size.height * 0.040),
              label: 'Hospitals'
              // , overflow: TextOverflow.ellipsis,),
              ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/telephone1.svg",
                  width: MediaQuery.of(context).size.height * 0.040),
              label: 'Help Line'
              // ,overflow: TextOverflow.ellipsis,),
              ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/blood-bank1.svg",
                  width: MediaQuery.of(context).size.height * 0.040),
              label: 'Near By'
              // , overflow: TextOverflow.ellipsis,),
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
            builder: (BuildContext context) => NavigationHomeScreen("Home"),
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
      // print(selected);
    });
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String? s1 = mycasetype;
        String s2 = CaseNumberEditTextController.text;

        if (mycasetype == null) {
          progressDialog?.dismiss();
          // final snackBar = SnackBar(content: Text("Please Select Card Type"));
          // ScaffoldMessenger.of(context).showSnackBar(snackBar);
          showSnackBarMessage("Please Select Card Type", false);
        } else if (CaseNumberEditTextController.text == "") {
          progressDialog?.dismiss();
          // final snackBar = SnackBar(content: Text("Please Enter Card Number "));
          // ScaffoldMessenger.of(context).showSnackBar(snackBar);
          showSnackBarMessage("Please Enter Card Number ", false);
        } else {
          setState(() {
            displaycasefinallistmain.clear();
          });

          if (mycasetype != null &&
              mycasetype == "EHS" &&
              CaseNumberEditTextController.text != null) {
            var user = await apiService
                .getEHScasedetails(CaseNumberEditTextController.text);

            try {
              if (user.getdisplaycasefinallist.isEmpty) {
                setState(() {
                  displaycasefinallistmain = user.getdisplaycasefinallist;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage("Data Found", false);
              }
            } catch (_) {
              excep = user;
              String? errormessage = excep.ErrorMessage;
              if (errormessage!.isNotEmpty) {
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(errormessage));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage(errormessage, false);
              }
            }

            setState(() {
              displaycasefinallistmain = user.getdisplaycasefinallist;
            });
            progressDialog?.dismiss();

            // Fluttertoast.showToast(msg: "Dr YSR Aarogyasri Scheme Case List", toastLength: Toast.LENGTH_SHORT);
          } else if (mycasetype != null &&
              mycasetype == "WJHS" &&
              CaseNumberEditTextController.text != null) {
            var user = await apiService
                .getWJHScasedetails(CaseNumberEditTextController.text);

            try {
              if (user.getdisplaycasefinallist.isEmpty) {
                setState(() {
                  displaycasefinallistmain = user.getdisplaycasefinallist;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage("Data Found", false);
              }
            } catch (_) {
              excep = user;
              String? errormessage = excep.ErrorMessage;
              if (errormessage!.isNotEmpty) {
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(errormessage));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage(errormessage, false);
              }
            }

            setState(() {
              displaycasefinallistmain = user.getdisplaycasefinallist;
            });
            progressDialog?.dismiss();

            // Fluttertoast.showToast(msg: "Employee Health Scheme Case List", toastLength: Toast.LENGTH_SHORT);
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: "Please enter vaild details",
                toastLength: Toast.LENGTH_SHORT);
          }
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        // final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        showSnackBarMessage("No Internet Connectivity", false);
      }
    });
  }
}
