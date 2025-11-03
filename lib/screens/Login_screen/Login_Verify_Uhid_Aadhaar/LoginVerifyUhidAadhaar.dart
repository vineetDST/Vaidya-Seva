import 'package:ysraarogyasri_app/models/encrypt_beforeSubmit.dart';
import 'package:ysraarogyasri_app/models/get_EJPIdByScannedCardNum.dart';
import 'package:ysraarogyasri_app/models/login_bean.dart';
import 'package:ysraarogyasri_app/models/login_request_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaar_request_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/BarCode_scan/barcode_scan_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_With_UHID_Aadhaar_Number/LoginVerifywithUHIDandAadhaarandPhoneNo.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class LoginVerifyUhidAadhaarScreen extends StatefulWidget {
  final String houseHoldCardNoVal;
  final String encryptedNoVal;

  LoginVerifyUhidAadhaarScreen(this.houseHoldCardNoVal, this.encryptedNoVal,
      {Key? key})
      : super(key: key);

  @override
  LoginVerifyUhidAadhaarScreenState createState() =>
      LoginVerifyUhidAadhaarScreenState();
}

class LoginVerifyUhidAadhaarScreenState
    extends State<LoginVerifyUhidAadhaarScreen> {
  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  VerifyRegisterUHIDandAadhaarRequestModel?
      verifyRegisterUHIDandAadhaarRequestModel;
  TextStyle style17forfotter =
      new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black54);
  bool hidePassword = true;

  TextEditingController UserNumberEditTextController = TextEditingController();
  TextEditingController PasswordEditTextController = TextEditingController();

  String qrCodeResult = "Not Yet Scanned";

  List SchemeTypeList = [
    "Employee/Pensioner",
    "Journalist",
  ];
  String? myschemetype;
  String? accesstokenValue;
  String? useridvalue;

  /*SharedPreferences prefs;
  SharedPreferences prefsforguestlogin;
  SharedPreferences tokenprefs;
  SharedPreferences useridprefs;
  SharedPreferences userNameprefs;
  SharedPreferences userCardNumprefs;*/

  @override
  void initState() {
    super.initState();
    verifyRegisterUHIDandAadhaarRequestModel =
        new VerifyRegisterUHIDandAadhaarRequestModel();
    /* setState(() {
      UserNumberEditTextController.text = widget.houseHoldCardNoVal;
    });*/
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: new IconButton(
          icon: new Icon(Icons.keyboard_backspace,
              color: Colors.black54,
              size: MediaQuery.of(context).size.height * 0.060),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        /*title: Text(
          'Forgot Password',
          style: TextStyle(
            fontSize: 25.0,
            color: Theme.of(context).accentColor,
          ),
        ),*/
        actions: <Widget>[
          /* Container(
              width: 30,
              height: 30,
              margin: EdgeInsets.only(top: 12.5, bottom: 12.5, right: 20),
              child: InkWell(
                borderRadius: BorderRadius.circular(300),
                onTap: () {
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/ysr.png'),
                  backgroundColor: Colors.white,
                ),
              )),*/
        ],
      ),
      resizeToAvoidBottomInset: true,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      body: Material(
        type: MaterialType.transparency,
        child: Container(
          padding: EdgeInsets.only(
              // top: MediaQuery.of(context).size.height * 0.060,
              ),
          color: Colors.white,
          child: ListView(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Container(
                // flex: 5,
                child: ColoredBox(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                          margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.010),
                          height: MediaQuery.of(context).size.height * 0.230,
                          width: MediaQuery.of(context).size.height * 0.240,
                          color: Colors.white,
                          child: new Image.asset(
                            'assets/ysrsplash.png',
                          )),
                      /*SizedBox(
                        height: MediaQuery.of(context).size.height * 0.020),
                    Text(
                      "ఆరోగ్యశ్రీ యాప్",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.026,
                          color: Colors.lightGreen[900],
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "AAROGYASRI APP",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.026,
                          color: Colors.blue[900],
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),*/

                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.020),

                      /*Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.065,
                        right: MediaQuery.of(context).size.height * 0.065,
                        top: MediaQuery.of(context).size.height * 0.025) ,
                    height:  SizeConfig.blockSizeVertical * 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(spreadRadius: 1),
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
                                value: myschemetype,
                                iconSize: 30,
                                icon: (null),
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                ),
                                hint: Text('Select Scheme'),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    myschemetype = newValue;
                                    print(myschemetype);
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
                  ),*/
                    ],
                  ),
                ),
              ),
              Container(
                // flex: 10,
                child: ColoredBox(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: new EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.020,
                            left: MediaQuery.of(context).size.height * 0.025,
                            right: MediaQuery.of(context).size.height * 0.0,
                            bottom: MediaQuery.of(context).size.height * 0.035),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "Enter UHID and Aadhaar No",
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.025,
                                color: Colors.blue[900],
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ),
                      Padding(
                        padding: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.030,
                            right: MediaQuery.of(context).size.height * 0.030,
                            bottom: MediaQuery.of(context).size.height * 0.025),
                        child: new TextFormField(
                          controller: UserNumberEditTextController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(15),
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                          textCapitalization: TextCapitalization.characters,
                          style: TextStyle(color: Colors.black54),
                          keyboardType: TextInputType.number,
                          // onSaved: (input) => loginRequestModel.email = input,
                          validator: (input) => input!.length < 3
                              ? "Username should be more than 3 characters"
                              : null,
                          /* validator: (input) => !input.contains('@')
                              ? "Email Id should be valid"
                              : null,*/
                          decoration: new InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.all(
                                MediaQuery.of(context).size.height * 0.020),
                            filled: true,
                            fillColor: Colors.black12,
                            hintText: "UHID No.",
                            hintStyle: TextStyle(color: Colors.black54),
                            /* // below code for rectangular box even without touching
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // below code only for underline with custom color
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Theme.of(context).accentColor)),
                                                                           */
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                              borderSide: BorderSide(color: Colors.lightBlue),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0)),
                              borderSide: BorderSide(color: Colors.white70),
                            ),

                            /* suffixIcon: Padding(

                              padding:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
                              child:
                            SvgPicture.asset("assets/hccard.svg",
                              width: MediaQuery.of(context).size.height * 0.020,
                              height:MediaQuery.of(context).size.height * 0.020 ,
                            ),
                            ),*/
                          ),
                        ),
                      ),
                      // SizedBox(height: SizeConfig.blockSizeVertical * 2),
                      Padding(
                        padding: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.030,
                            right: MediaQuery.of(context).size.height * 0.030,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        child: new TextFormField(
                          controller: PasswordEditTextController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(15),
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                          style: TextStyle(color: Colors.black54),
                          keyboardType: TextInputType.number,
                          /* onSaved: (input) => loginRequestModel.password =
                          base64.encode(utf8.encode(input)),*/
                          validator: (input) => input!.length < 3
                              ? "Password should be more than 3 characters"
                              : null,
                          // obscureText: hidePassword,
                          decoration: new InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.all(
                                MediaQuery.of(context).size.height * 0.020),
                            filled: true,
                            fillColor: Colors.black12,
                            hintText: "Family Head Aadhar No.",
                            hintStyle: TextStyle(color: Colors.black54),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                              borderSide: BorderSide(color: Colors.lightBlue),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0)),
                              borderSide: BorderSide(color: Colors.white70),
                            ),

                            /* suffixIcon: Padding(
                            padding:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
                            child:
                          SvgPicture.asset("assets/idcard.svg",
                              width: MediaQuery.of(context).size.height * 0.020,
                             height:MediaQuery.of(context).size.height * 0.020 ,
                          ),
                          ),*/
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.050,
                          top: MediaQuery.of(context).size.height * 0.04,
                          bottom: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.050,
                        ),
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
                                  Colors.blue[700]!,
                                  Colors.blue[700]!
                                ])),
                        alignment: Alignment.center,
                        // height:
                        // MediaQuery.of(context).size.height * 0.070,
                        child: TextButton(
                          onPressed: () async {
                            // progressDialog?.showMaterial(title: "Authenticating", message: "Please wait");
                            submitForEncryption();
                          },
                          child: Text("Verify",
                              textAlign: TextAlign.center,
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void submitForEncryption() {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter UHID No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: 'Please Enter UHID No', toastLength: Toast.LENGTH_LONG);
        } else if (PasswordEditTextController.text == "" ||
            PasswordEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter Family Head Aadhaar No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: "Please Enter Aadhaar No", toastLength: Toast.LENGTH_SHORT);
        } else {
          /* setState(() {
            verifyRegisterUHIDandAadhaarRequestModel.cardnum = UserNumberEditTextController.text;
            verifyRegisterUHIDandAadhaarRequestModel.actionty = "verifyregister";
            verifyRegisterUHIDandAadhaarRequestModel.uhidnum = PasswordEditTextController.text;
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              // progressDialog?.showMaterial(title: "Authenticating", message: "Please wait");

              EncryptBeforeSubmit user = await apiService
                  .submitForEncrypt(PasswordEditTextController.text);

              if (user.encryption != null) {
                // progressDialog?.dismiss();

                // Fluttertoast.showToast(msg: user.encryption , toastLength: Toast.LENGTH_SHORT);
                submitForEncryptionforUHID(user.encryption!);

                /* if(user.encryption.contains("Mobile number is not registered")) {
                  registerMobilealert.showError(context, user.encryption, UserNumberEditTextController.text);
                }else {
                  // Show alert dialog
                  customalert.showError(context, user.encryption, UserNumberEditTextController.text);
                  // Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);
                  }*/
              } else if (user.ErrorMessage != null) {
                // progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.ErrorMessage!));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                // progressDialog?.dismiss();Fluttertoast.showToast(msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
              }

              /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
            } else {
              // progressDialog?.dismiss();
              final snackBar = SnackBar(
                  content: Text("No Internet, Check Connectivity!"),
                  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(
            content: Text("No Internet, Check Connectivity!"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void submitForEncryptionforUHID(String encryptedAadhar) {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter UHID No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: 'Please Enter UHID No', toastLength: Toast.LENGTH_LONG);
        } else if (PasswordEditTextController.text == "" ||
            PasswordEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter Family Head Aadhaar No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: "Please Enter Aadhaar No", toastLength: Toast.LENGTH_SHORT);
        } else {
          /* setState(() {
            verifyRegisterUHIDandAadhaarRequestModel.cardnum = UserNumberEditTextController.text;
            verifyRegisterUHIDandAadhaarRequestModel.actionty = "verifyregister";
            verifyRegisterUHIDandAadhaarRequestModel.uhidnum = PasswordEditTextController.text;
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              // progressDialog?.showMaterial(title: "Authenticating", message: "Please wait");

              EncryptBeforeSubmit user = await apiService
                  .submitForEncrypt(UserNumberEditTextController.text);

              if (user.encryption != null) {
                // progressDialog?.dismiss();

                // Fluttertoast.showToast(msg: user.encryption , toastLength: Toast.LENGTH_SHORT);
                validateentriesatsubmit(encryptedAadhar, user.encryption!);

                /* if(user.encryption.contains("Mobile number is not registered")) {
                  registerMobilealert.showError(context, user.encryption, UserNumberEditTextController.text);
                }else {
                  // Show alert dialog
                  customalert.showError(context, user.encryption, UserNumberEditTextController.text);
                  // Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);
                  }*/
              } else if (user.ErrorMessage != null) {
                // progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.ErrorMessage!));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                // progressDialog?.dismiss();Fluttertoast.showToast(msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
              }

              /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
            } else {
              // progressDialog?.dismiss();
              final snackBar = SnackBar(
                  content: Text("No Internet, Check Connectivity!"),
                  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(
            content: Text("No Internet, Check Connectivity!"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validateentriesatsubmit(
      String encryptedAadhar, String encryptedvalUHID) {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter UHID No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: 'Please Enter UHID No', toastLength: Toast.LENGTH_LONG);
        } else if (PasswordEditTextController.text == "" ||
            PasswordEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter Family Head Aadhaar No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: "Please Enter Aadhaar No", toastLength: Toast.LENGTH_SHORT);
        } else {
          /* setState(() {
            verifyRegisterUHIDandAadhaarRequestModel.cardnum = UserNumberEditTextController.text;
            verifyRegisterUHIDandAadhaarRequestModel.actionty = "verifyregister";
            verifyRegisterUHIDandAadhaarRequestModel.uhidnum = PasswordEditTextController.text;
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Authenticating", message: "Please wait");

              VerifyRegisterUHIDandAadhaarResponseModel user = await apiService
                  .verifyLoginUHIDandAadhaar(encryptedvalUHID, encryptedAadhar);

              if (user.message != null) {
                progressDialog?.dismiss();

                Fluttertoast.showToast(
                    msg: user.message!, toastLength: Toast.LENGTH_SHORT);

                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return LoginVerifywithUHIDAadhaarPhoneNoScreen(
                          UserNumberEditTextController.text,
                          PasswordEditTextController.text,
                          encryptedvalUHID,
                          encryptedAadhar);
                    },
                  ),
                );

                /*Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => LoginVerifywithUHIDAadhaarPhoneNoScreen(UserNumberEditTextController.text, PasswordEditTextController.text)),
                        (Route<dynamic> route) => false);*/
              } else if (user.ErrorMessage != null) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.ErrorMessage!));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                progressDialog?.dismiss();
                Fluttertoast.showToast(
                    msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
              }

              /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
            } else {
              // progressDialog?.dismiss();
              final snackBar = SnackBar(
                  content: Text("No Internet, Check Connectivity!"),
                  backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(
            content: Text("No Internet, Check Connectivity!"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
