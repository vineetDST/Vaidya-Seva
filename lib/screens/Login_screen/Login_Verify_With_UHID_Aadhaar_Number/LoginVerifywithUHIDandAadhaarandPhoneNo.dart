import 'package:ysraarogyasri_app/models/get_EJPIdByScannedCardNum.dart';
import 'package:ysraarogyasri_app/models/login_bean.dart';
import 'package:ysraarogyasri_app/models/login_request_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaarPhone_response_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaarandPhone_request_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/BarCode_scan/barcode_scan_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_GetOTP_With_Uhid_Aadhaar_PhoneNo/LoginGetOTPwithUHIDAadhaarPhoneNo.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/LoginVerifyUhidAadhaar.dart';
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

class LoginVerifywithUHIDAadhaarPhoneNoScreen extends StatefulWidget {
  final String houseHoldCardNoVal;
  final String AadhaarCardNoVal;
  final String encryhouseHoldCardNoVal;
  final String encryAadhaarCardNoVal;
  LoginVerifywithUHIDAadhaarPhoneNoScreen(
      this.houseHoldCardNoVal,
      this.AadhaarCardNoVal,
      this.encryhouseHoldCardNoVal,
      this.encryAadhaarCardNoVal,
      {Key? key})
      : super(key: key);
  @override
  LoginVerifywithUHIDAadhaarPhoneNoScreenState createState() =>
      LoginVerifywithUHIDAadhaarPhoneNoScreenState();
}

class LoginVerifywithUHIDAadhaarPhoneNoScreenState
    extends State<LoginVerifywithUHIDAadhaarPhoneNoScreen> {
  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  VerifyRegisterUHIDandAadhaarandPhoneRequestModel?
      verifyRegisterUHIDandAadhaarandPhoneRequestModel;
  TextStyle style17forfotter =
      new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black54);
  bool hidePassword = true;

  TextEditingController UserNumberEditTextController = TextEditingController();
  TextEditingController PasswordEditTextController = TextEditingController();
  TextEditingController PhoneEditTextController = TextEditingController();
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
    verifyRegisterUHIDandAadhaarandPhoneRequestModel =
        new VerifyRegisterUHIDandAadhaarandPhoneRequestModel();
    setState(() {
      UserNumberEditTextController.text = widget.houseHoldCardNoVal;
      PasswordEditTextController.text = widget.AadhaarCardNoVal;
    });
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
                // flex: 6,
                child: ColoredBox(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                          margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00),
                          height: MediaQuery.of(context).size.height * 0.230,
                          width: MediaQuery.of(context).size.height * 0.240,
                          color: Colors.white,
                          child: new Image.asset(
                            'assets/ysrsplash.png',
                          )),
                      /* SizedBox(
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
                          height: MediaQuery.of(context).size.height * 0.010),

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
                            left: MediaQuery.of(context).size.height * 0.035,
                            right: MediaQuery.of(context).size.height * 0.035,
                            bottom: MediaQuery.of(context).size.height * 0.025),
                        child: new TextFormField(
                          readOnly: true,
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
                            left: MediaQuery.of(context).size.height * 0.035,
                            right: MediaQuery.of(context).size.height * 0.035,
                            bottom: MediaQuery.of(context).size.height * 0.025),
                        child: new TextFormField(
                          readOnly: true,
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

                            /* suffixIcon:  Padding(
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

                      Padding(
                        padding: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.035,
                            right: MediaQuery.of(context).size.height * 0.035,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        child: new TextFormField(
                          controller: PhoneEditTextController,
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
                            hintText: "Phone",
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
                            /*  prefixIcon: Icon(
                              Icons.lock,
                              color: Colors.black45,
                            ),*/

                            /* suffixIcon:  Padding(
                              padding:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
                              child:
                            SvgPicture.asset("assets/telephone.svg",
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
                          top: MediaQuery.of(context).size.height * 0.040,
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
                            validateentriesatsubmit();
                          },
                          child: Text("Get OTP",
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

  void validateentriesatsubmit() {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          Fluttertoast.showToast(
              msg: 'Please Enter UHID', toastLength: Toast.LENGTH_LONG);
        } else if (PasswordEditTextController.text == "" ||
            PasswordEditTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter Aadhaar No", toastLength: Toast.LENGTH_SHORT);
        } else if (PhoneEditTextController.text == "" ||
            PhoneEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter Phone Number"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: "Please Enter Phone Number", toastLength: Toast.LENGTH_SHORT);
        } else if (PhoneEditTextController.text.length < 10) {
          Fluttertoast.showToast(
              msg: 'Please Enter 10 digit Contact Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (PhoneEditTextController.text[0] != "5" &&
            PhoneEditTextController.text[0] != "6" &&
            PhoneEditTextController.text[0] != "7" &&
            PhoneEditTextController.text[0] != "8" &&
            PhoneEditTextController.text[0] != "9") {
          Fluttertoast.showToast(
              msg: 'Contact Number should start from 5 to 9',
              toastLength: Toast.LENGTH_SHORT);
        } else {
          /* setState(() {

            verifyRegisterUHIDandAadhaarandPhoneRequestModel.cardnum = UserNumberEditTextController.text;
            verifyRegisterUHIDandAadhaarandPhoneRequestModel.actionty = "register";
            verifyRegisterUHIDandAadhaarandPhoneRequestModel.uhidnum = PasswordEditTextController.text;
            verifyRegisterUHIDandAadhaarandPhoneRequestModel.mobileNum = PhoneEditTextController.text;
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Authenticating", message: "Please wait");

              VerifyRegisterUHIDandAadhaarPhoneResponseModel user =
                  await apiService.verifyLoginUHIDandAadhaarandPhone(
                      widget.encryhouseHoldCardNoVal,
                      widget.encryAadhaarCardNoVal,
                      PhoneEditTextController.text);

              if (user.message != null) {
                progressDialog?.dismiss();

                Fluttertoast.showToast(
                    msg: user.message!, toastLength: Toast.LENGTH_SHORT);

                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return LoginGetOTPwithUHIDAadhaarPhoneNoScreen(
                          UserNumberEditTextController.text,
                          PasswordEditTextController.text,
                          PhoneEditTextController.text,
                          widget.encryhouseHoldCardNoVal,
                          widget.encryAadhaarCardNoVal);
                    },
                  ),
                );

                /* Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => LoginGetOTPwithUHIDAadhaarPhoneNoScreen(UserNumberEditTextController.text, PasswordEditTextController.text, PhoneEditTextController.text)),
                        (Route<dynamic> route) => false);*/
              } else if (user.ErrorMessage != null) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(
                    content: Text(user.ErrorMessage!),
                    backgroundColor: Colors.deepOrange);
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

  void validateentriesatsubmitforGuest() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        /*prefsforguestlogin = await SharedPreferences.getInstance();
        prefsforguestlogin.setString('check_Guestloggedin', "YES");*/
        await UserSecureStorage.setIfGuestLogged("YES");

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("Hospitals"),
          ),
          (Route route) => false,
        );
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
