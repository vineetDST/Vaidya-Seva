import 'package:ysraarogyasri_app/models/getcardfinallist.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';

import 'package:fluttertoast/fluttertoast.dart';

class CardSearchScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _CardSearchScreenState createState() => _CardSearchScreenState();
}

class _CardSearchScreenState extends State<CardSearchScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CardNumberEditTextController = TextEditingController();
  List<GetCardFinalList> displaycardfinallistmain = [];
  GetCardFinalList discardplayfinallist = new GetCardFinalList();
  ExceptionHandle excep = ExceptionHandle();

  List CardTypeList = [
    "EHS",
    "Pensioner ID",
    "WJHS",
  ];
  String? mycardtype;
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
          title: Text(
            "Card Search",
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
      body: Column(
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
                              borderRadius: BorderRadius.circular(10),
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
                                        value: mycardtype,
                                        iconSize:
                                            MediaQuery.of(context).size.height *
                                                0.045,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.022,
                                        ),
                                        hint: Text(
                                          'Select Card Type',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            CardNumberEditTextController
                                                .clear();
                                            displaycardfinallistmain.clear();
                                            mycardtype = newValue!;
                                            // print(mycardtype);
                                          });
                                        },
                                        items: CardTypeList?.map((item) {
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
                              borderRadius: BorderRadius.circular(10),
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
                              controller: CardNumberEditTextController,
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
                                hintText: "Enter Card Number",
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
                                borderRadius: BorderRadius.circular(10),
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
                                  style: TextStyle(color: Colors.white),
                                  overflow: TextOverflow.ellipsis,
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
          displaycardfinallistmain.isEmpty || displaycardfinallistmain == null
              ? Container()
              :
              // Center(child: Text(displaycardfinallistmain.length.toString())),
              Expanded(
                  child: ListView.builder(
                    physics: ScrollPhysics(),
                    // physics: const AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: displaycardfinallistmain.length,
                    itemBuilder: (BuildContext context, int index) {
                      discardplayfinallist = displaycardfinallistmain[index];

                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.height * 0.006,
                            vertical: 0.0),
                        color: Colors.white,
                        child: Card(
                          color: Colors.blueGrey[50],
                          child: Container(
                            height: mycardtype == "EHS" ||
                                    mycardtype == "WJHS" ||
                                    mycardtype == "Pensioner ID"
                                ? SizeConfig.blockSizeVertical * 19
                                : SizeConfig.blockSizeVertical * 24,

                            // height:  MediaQuery.of(context).size.height * 0.240,
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.height * 0.006,
                                vertical:
                                    MediaQuery.of(context).size.height * 0.006),
                            child: Expanded(
                              flex: 3,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            "Name : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022,
                                                color: Colors.black87),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 7,
                                          child: Text(
                                            discardplayfinallist.name != null
                                                ? discardplayfinallist.name!
                                                : "Name",
                                            style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Visibility(
                                          visible: mycardtype == "EHS" ||
                                                  mycardtype == "WJHS" ||
                                                  mycardtype == "Pensioner ID"
                                              ? false
                                              : true,
                                          child: Expanded(
                                            flex: 3,
                                            child: Text(
                                              "Status : ",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022,
                                                  color: Colors.black87),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: mycardtype == "EHS" ||
                                                  mycardtype == "WJHS" ||
                                                  mycardtype == "Pensioner ID"
                                              ? false
                                              : true,
                                          child: Expanded(
                                            flex: 4,
                                            child: Text(
                                              discardplayfinallist.status !=
                                                      null
                                                  ? discardplayfinallist.status!
                                                  : "Status",
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            "Card Number : ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022,
                                                color: Colors.black87),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child: Text(
                                            discardplayfinallist.cardNumber !=
                                                    null
                                                ? discardplayfinallist
                                                    .cardNumber!
                                                : "Card Number",
                                            style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  "Relation : ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                      color: Colors.black87),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  discardplayfinallist
                                                              .relation !=
                                                          null
                                                      ? discardplayfinallist
                                                          .relation!
                                                      : "Relation",
                                                  style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ]),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                        color: Colors.white,
                                        width:
                                            MediaQuery.of(context).size.height *
                                                0.130,
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.170,
                                        child: discardplayfinallist.photoFlag ==
                                                "Y"
                                            ? Image.memory(base64.decode(
                                                discardplayfinallist.photo!))
                                            : Image.asset(
                                                'assets/dark_placeholder.jpg',
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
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
            // overflow: TextOverflow.ellipsis,),
          ),
          BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/telephone1.svg",
                  width: MediaQuery.of(context).size.height * 0.040),
              label: 'Help Line'
              // , overflow: TextOverflow.ellipsis,),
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
      // print(selected);
    });
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String? s1 = mycardtype;
        String s2 = CardNumberEditTextController.text;

        if (mycardtype == null) {
          progressDialog?.dismiss();
          // final snackBar = SnackBar(content: Text("Please Select Card Type"));
          // ScaffoldMessenger.of(context).showSnackBar(snackBar);
          showSnackBarMessage("Please Select Card Type", false);
        } else if (CardNumberEditTextController.text == "") {
          progressDialog?.dismiss();
          // final snackBar = SnackBar(content: Text("Please Enter Card Number "));
          // ScaffoldMessenger.of(context).showSnackBar(snackBar);
          showSnackBarMessage("Please Enter Card Number ", false);
        } else {
          setState(() {
            displaycardfinallistmain.clear();
          });

          if (mycardtype != null &&
              mycardtype == "EHS" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getehsdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage(" Data Found", false);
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "WJHS" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getWJHSdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage(" Data Found", false);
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /*Fluttertoast.showToast(
              msg: "UHID Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Pensioner ID" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getPensionerdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                showSnackBarMessage(" Data Found", false);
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Aadhar Card List", toastLength: Toast.LENGTH_SHORT);*/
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
        // final snackBar = SnackBar(
        //     content: Text(
        //   "No Internet Connectivity",
        //   overflow: TextOverflow.ellipsis,
        // ));
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);
        showSnackBarMessage("No Internet Connectivity", false);
      }
    });
  }
}
