import 'package:flutter/gestures.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/MyWidgets/MobileScanner.dart';
import 'package:ysraarogyasri_app/models/encrypt_beforeSubmit.dart';
import 'package:ysraarogyasri_app/models/get_EJPIdByScannedCardNum.dart';
import 'package:ysraarogyasri_app/models/guestlogin_request.dart';
import 'package:ysraarogyasri_app/models/guestlogin_response.dart';
import 'package:ysraarogyasri_app/models/login_bean.dart';
import 'package:ysraarogyasri_app/models/login_request_bean.dart';
import 'package:ysraarogyasri_app/models/submit_ahid_aadhaar_request_bean.dart';
import 'package:ysraarogyasri_app/models/submit_phone_userid_response.dart';
import 'package:ysraarogyasri_app/models/submit_uhid_aadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/BarCode_scan/barcode_scan_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Continue_GetOTP_With_Number/Login_continue_with_number_for_otp.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_GetOTP_With_Uhid_Aadhaar_PhoneNo/LoginGetOTPwithUHIDAadhaarPhoneNo.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_With_UHID_Aadhaar_Number/LoginVerifywithUHIDandAadhaarandPhoneNo.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/EncryptionForAadhaar.dart';
import 'package:ysraarogyasri_app/utils/RegisterMobileNoAlert.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:barcode_scan/barcode_scan.dart';
// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';
import 'Login_Verify_Uhid_Aadhaar/LoginVerifyUhidAadhaar.dart';
import 'Login_Verify_Uhid_Aadhaar/Login_alert.dart';
// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_barcode_scanner_plus/flutter_barcode_scanner_plus.dart';


/*import 'package:encrypt/encrypt.dart';
import 'package:encrypt/encrypt.dart' as encrypt;*/

import 'package:encrypt/encrypt.dart' as encrypt;

// import 'package:flutter/material.dart' hide Key;

class LoginScreen extends StatefulWidget {
  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginScreen> {
  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  LoginAlert customalert = new LoginAlert();
  RegisterMobileNoAlert registerMobilealert = new RegisterMobileNoAlert();
  GuestLoginRequestModel? guestloginRequestModel;
  SubmitUHIDAadhaarRequestModel? submitUHIDAadhaarRequestModel;
  TextStyle style17forfotter =
      new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black54);
  bool hidePassword = true;

  MyEncryptionDecryption instsane = MyEncryptionDecryption();
  TextEditingController UserNumberEditTextController = TextEditingController();
  TextEditingController PasswordEditTextController = TextEditingController();

  String qrCodeResult = "Not Yet Scanned";

  String key = "aesEncryptionKey";
  String iv = "aesEncryptionIV!";

  List SchemeTypeList = [
    "Employee/Pensioner",
    "Journalist",
  ];
  String? myschemetype;
  String? accesstokenValue;
  String? useridvalue;

  /*SharedPreferences userPhotoFlagprefs;
  SharedPreferences userPhotovalprefs;
  SharedPreferences uhidprefs;
  SharedPreferences prefs;
  SharedPreferences prefsforguestlogin;
  SharedPreferences tokenprefs;
  SharedPreferences useridprefs;
  SharedPreferences userNameprefs;
  SharedPreferences userCardNumprefs;*/

  @override
  void initState() {
    super.initState();

    /* setState(() {
      UserNumberEditTextController.text = "10138259421";
    });*/

    submitUHIDAadhaarRequestModel = new SubmitUHIDAadhaarRequestModel();
    guestloginRequestModel = new GuestLoginRequestModel();
  }

/*
  Encrypted encrypt(String plainText){

     // static final keyFernet = encrypt.Key.fromUtf8('TechWithVPIsBestTechWithVPIsBest');


    final key1 = Key.fromUtf8(key);
    final iv1 = IV.fromUtf8(iv);
    final encrypter = Encrypter(AES(key1));
    print("Dart Output…!!!");
    print("IV: " + iv1.bytes.toString());
    print("Key: " + key1.bytes.toString());
    final encrypted = encrypter.encrypt(plainText, iv: iv1);
    print("Encrypted: "+ encrypted.bytes.toString());
    print("Base64: "+encrypted.base64);
    return encrypted;
  }


  String decrypt(Encrypted encrypted){
    final key1 = Key.fromUtf8(key);
    final iv1 = IV.fromUtf8(iv);
    final encrypter = Encrypter(AES(key1));
    final decrypted = encrypter.decrypt(encrypted, iv: iv1);
    print("Decrypted: "+ decrypted);
    return decrypted;
  }*/

  Future<void> scanQr() async {
    try {
      FlutterBarcodeScanner.scanBarcode('#2A99CF', 'Cancel', true, ScanMode.QR)
          .then((value) {
        setState(() {
          qrCodeResult = value;
          UserNumberEditTextController.text = qrCodeResult;
        });
      });
    } catch (e) {
      setState(() {
        Fluttertoast.showToast(
            msg: "unable to read this ", toastLength: Toast.LENGTH_SHORT);
      });
    }
  }

  // void scanQr() async {
  //   try {
  //     await Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => MobileScanner(
  //           onDetect: (value, agrs) {
  //             setState(() {
  //               qrCodeResult = value;
  //               UserNumberEditTextController.text = value;
  //             });
  //           },
  //           allowDuplicates: false,
  //         ),
  //       ),
  //     );
  //   } catch (e) {
  //     Fluttertoast.showToast(
  //       msg: "Unable to read this",
  //       toastLength: Toast.LENGTH_SHORT,
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      body: Material(
        type: MaterialType.transparency,
        child: Container(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).size.height * 0.060,
          ),
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Expanded(
                flex: 6,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Container(
                        height: MediaQuery.of(context).size.height * 0.260,
                        width: MediaQuery.of(context).size.height * 0.240,
                        color: Colors.white,
                        child: new Image.asset(
                          'assets/ysrsplash.png',
                        )),
                    SizedBox(
                        height: MediaQuery.of(context).size.height * 0.020),

                    /* Text(
                      "ఆరోగ్యశ్రీ యాప్",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.026,
                          color: Colors.lightGreen[900],
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),*/

                    /*Text(
                      "AAROGYASRI APP",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.026,
                          color: Colors.blue[900],
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),*/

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
              Expanded(
                flex: 10,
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
                            "USER LOGIN",
                            style: TextStyle(
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.032,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2169B2),
                              // fontWeight: FontWeight.bold
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ),

                      Container(
                        padding: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.025,
                            right: MediaQuery.of(context).size.height * 0.025,
                            bottom: MediaQuery.of(context).size.height * 0.025),
                        child: new TextFormField(
                          controller: UserNumberEditTextController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(12),
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                          textCapitalization: TextCapitalization.characters,
                          style: TextStyle(color: Colors.black),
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
                            contentPadding: EdgeInsets.fromLTRB(
                              MediaQuery.of(context).size.height * 0.020,
                              MediaQuery.of(context).size.height * 0.020,
                              MediaQuery.of(context).size.height * 0.020,
                              MediaQuery.of(context).size.height * 0.020,
                            ),
                            filled: true,
                            fillColor: Color(0xFFFCFCFC),
                            hintText: "* Enter UHID or Aadhar No",
                            hintStyle: TextStyle(color: Color(0xFF5C6B81)),
                            /* // below code for rectangular box even without touching
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // below code only for underline with custom color
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Theme.of(context).accentColor)),

                                                                           */
                            /*focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5.0),
                            borderSide: BorderSide(color: Colors.lightBlue),
                          ),*/

                            focusColor: Colors.white70,

                            /* enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(5.0)),
                            borderSide: BorderSide(color: Colors.white70),
                          ),*/

                            /* prefixIcon: Icon(
                            Icons.credit_card,
                            color: Colors.black45,
                          ),*/
                          ),
                        ),
                      ),

                      /* Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.000,
                          bottom: MediaQuery.of(context).size.height * 0.00) ,
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.000,
                          bottom: MediaQuery.of(context).size.height * 0.00),
                      height:MediaQuery.of(context).size.height * 0.022,
                      child:Divider(
                        height: SizeConfig.blockSizeVertical * 2,
                        color: Colors.grey.withOpacity(.6),
                      ),
                    ),*/

                      // SizedBox(height: SizeConfig.blockSizeVertical * 2),
                      /*  Padding(
                      padding: new EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.025,
                          right: MediaQuery.of(context).size.height * 0.025,
                          bottom: MediaQuery.of(context).size.height * 0.010),
                      child: new TextFormField(
                        controller: PasswordEditTextController,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(15),
                        ],
                        style: TextStyle(color: Colors.black45),
                        keyboardType: TextInputType.text,
                        */ /* onSaved: (input) => loginRequestModel.password =
                          base64.encode(utf8.encode(input)),*/ /*
                        validator: (input) => input!.length < 3
                            ? "Password should be more than 3 characters"
                            : null,
                        obscureText: hidePassword,
                        decoration: new InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.fromLTRB(
                            MediaQuery.of(context).size.height * 0.012,
                            MediaQuery.of(context).size.height * 0.012,
                            MediaQuery.of(context).size.height * 0.012,
                            MediaQuery.of(context).size.height * 0.012,
                          ),
                          filled: true,
                          fillColor: Colors.black12,
                          hintText: "Enter Password*",
                          hintStyle: TextStyle(color: Colors.black26),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5.0),
                            borderSide: BorderSide(color: Colors.lightBlue),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          prefixIcon: Icon(
                            Icons.lock,
                            color: Colors.black45,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                            color: Colors.black45,
                            icon: Icon(hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility),
                          ),
                        ),
                      ),
                    ),
*/
                      /*  Padding(
                      padding: new EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.025,
                          right: MediaQuery.of(context).size.height * 0.025,
                          bottom: MediaQuery.of(context).size.height * 0.005),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return ForgotPasswordScreen();
                                },
                              ),
                            );
                            // Fluttertoast.showToast(msg: "Clicked on Forgot Password ", toastLength: Toast.LENGTH_SHORT);
                          },
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.blue,
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                              color: Colors.blue,
                              // fontWeight: FontWeight.bold
                            ),
                            textAlign: TextAlign.end,
                          ),
                        ),
                      ),
                    ),*/

                      Container(
                        margin: new EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.005,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.height * 0.050,
                        height: MediaQuery.of(context).size.height * 0.050,
                        decoration: BoxDecoration(
                          border: Border.all(width: 2),
                          shape: BoxShape.circle,
                          // You can use like this way or like the below line
                          //borderRadius: new BorderRadius.circular(30.0),
                          color: Colors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text('OR'),
                          ],
                        ),
                      ),

                      Container(
                        // color: Colors.grey[300],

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
                                  Colors.grey[300]!,
                                  Colors.grey[300]!
                                ])),
                        margin: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.050,
                            right: MediaQuery.of(context).size.height * 0.050,
                            top: MediaQuery.of(context).size.height * 0.005,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        // alignment: Alignment.center,
                        /*width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,*/

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            GestureDetector(
                              onTap: () async {
                                UserNumberEditTextController.clear();

                                // String codeSanner = await BarcodeScanner.scan();

                                scanQr();

                                /*String codeSanner = await BarcodeScannerMain.scan();
                              String fetchedval = codeSanner;
                              //barcode scnner
                               setState(() {
                        qrCodeResult = codeSanner;
                        UserNumberEditTextController.text = qrCodeResult;
                      });*/

                                // DoAPICallForEJPIdFromScannedNum(codeSanner);

                                // Fluttertoast.showToast(msg: qrCodeResult, toastLength: Toast.LENGTH_SHORT);
                                // Fluttertoast.showToast(msg: "Clicked On Scanner", toastLength: Toast.LENGTH_SHORT);
                              },
                              child: Container(
                                  padding: new EdgeInsets.only(
                                      top: MediaQuery.of(context).size.height *
                                          0.005,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.010),
                                  height: MediaQuery.of(context).size.height *
                                      0.120,
                                  width: MediaQuery.of(context).size.height *
                                      0.120,
                                  color: Colors.white,
                                  child: new Image.asset('assets/qr_img.png',
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.050,
                                      fit: BoxFit.fill)),
                            ),

                            /* Padding(
                            padding: new EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.0,
                                right: MediaQuery.of(context).size.height * 0.0,
                                bottom: MediaQuery.of(context).size.height * 0.010),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                "Click to Scan",
                                style: TextStyle(
                                  fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                                  color: Colors.black38,
                                  // fontWeight: FontWeight.bold
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ),*/
                          ],
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.020,
                          top: MediaQuery.of(context).size.height * 0.020,
                          bottom: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.020,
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
                            // validateentriesatsubmit();

                            submitForEncryption();
                          },
                          child: Text("SUBMIT",
                              textAlign: TextAlign.center,
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: ColoredBox(
                  color: Colors.white,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Padding(
                          padding: new EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.025,
                              right: MediaQuery.of(context).size.height * 0.025,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.005),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: RichText(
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
                                      text: 'New to App ? ',
                                      style: TextStyle(color: Colors.black38)),
                                  TextSpan(
                                    text: 'Continue as Guest',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Color(0xFF737F92),
                                      color: Color(0xFF2169B2),
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // instsane.DoEncryption();

                                        validatGuestLoginsubmit();

                                        /* prefsforguestlogin.setString('check_Guestloggedin', "YES");
                              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                                builder: (BuildContext context) => NavigationHomeScreen("Hospitals"),), (Route route) => false,);
*/
                                        /*   Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (BuildContext context) =>
                                      TestingScreen(),
                                ),
                                (Route route) => false,
                              );*/

                                        // Fluttertoast.showToast(msg: "Clicked on Forgot Password ", toastLength: Toast.LENGTH_SHORT);
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ]),
                ),
              ),

              /* Expanded(
                flex: 1,
                child:ColoredBox(
                  color: Colors.blue[800],
                  child:

                Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Padding(
                        padding: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.025,
                            right: MediaQuery.of(context).size.height * 0.025,
                            bottom: MediaQuery.of(context).size.height * 0.005),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {


                              // instsane.DoEncryption();

                                validatGuestLoginsubmit();


                             */ /* prefsforguestlogin.setString('check_Guestloggedin', "YES");
                              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                                builder: (BuildContext context) => NavigationHomeScreen("Hospitals"),), (Route route) => false,);

*/ /*
                           */ /*   Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (BuildContext context) =>
                                      TestingScreen(),
                                ),
                                (Route route) => false,
                              );*/ /*

                              // Fluttertoast.showToast(msg: "Clicked on Forgot Password ", toastLength: Toast.LENGTH_SHORT);
                            },
                            child:


                            Text(
                              "Continue as Guest.",
                              style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.blue[300],
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.026,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),




                          ),



                        ),
                      ),
                    ]),
                ),
              ),*/
            ],
          ),
        ),
      ),
    );
  }

  void submitForEncryption() {
    FocusScope.of(context).unfocus();
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter UHID or Aadhaar No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: 'Please Enter UHID or Aadhaar No', toastLength: Toast.LENGTH_LONG);
        } else {
          /*setState(() {
            submitUHIDAadhaarRequestModel.houseHoldCardNo = UserNumberEditTextController.text;
            submitUHIDAadhaarRequestModel.actionType = "login";
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              /*customalert.showError(context, "user.message", "UhidorCardnumval");
              Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);*/

              // progressDialog?.showMaterial(title: "Authenticating", message: "Please wait");

              EncryptBeforeSubmit user = await apiService
                  .submitForEncrypt(UserNumberEditTextController.text);

              if (user.encryption != null) {
                // progressDialog?.dismiss();

                // Fluttertoast.showToast(msg: user.encryption , toastLength: Toast.LENGTH_SHORT);
                validateentriesatsubmit(user.encryption!);

                /* if(user.encryption.contains("Mobile number is not registered")) {
                  registerMobilealert.showError(context, user.encryption, UserNumberEditTextController.text);
                }else {
                  // Show alert dialog
                  customalert.showError(context, user.encryption, UserNumberEditTextController.text);
                  // Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);
                  }*/
              } else if (user.ErrorMessage != null) {
                // progressDialog?.dismiss();
                final snackBar = SnackBar(
                    content: Text(user.ErrorMessage!),
                    backgroundColor: Colors.deepOrange);
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                // progressDialog?.dismiss();
                Fluttertoast.showToast(
                    msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
              }

              /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
            } else {
              // progressDialog?.dismiss();
              final snackBar =
                  SnackBar(content: Text("No Internet, Check Connectivity!"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
        }
      } else {
        final snackBar = SnackBar(
            content: Text("No Internet, Check Connectivity!"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validateentriesatsubmit(String encryptedval) {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (UserNumberEditTextController.text == "" ||
            UserNumberEditTextController.text == null) {
          final snackBar = SnackBar(
              content: Text("Please Enter UHID or Aadhaar No"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          // Fluttertoast.showToast(msg: 'Please Enter UHID or Aadhaar No', toastLength: Toast.LENGTH_LONG);
        } else {


          customalert.showError(context, '', '',
              UserNumberEditTextController.text, encryptedval);
          /*setState(() {
            submitUHIDAadhaarRequestModel.houseHoldCardNo = UserNumberEditTextController.text;
            submitUHIDAadhaarRequestModel.actionType = "login";
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          // connectivityservice.checkconnectivity().then((intenet) async {
          //   if (intenet != null && intenet) {
          //     /*customalert.showError(context, "user.message", "UhidorCardnumval");
          //     Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);*/
          //
          //     progressDialog?.showMaterial(
          //         title: "Authenticating", message: "Please wait");
          //
          //     SubmitPhoneUserIDResponseModel user =
          //         await apiService.submitcheckmobileUserID(encryptedval);
          //
          //     if (user.message != null) {
          //       progressDialog?.dismiss();
          //       if (user.message!.contains("Mobile number is not registered")) {
          //         // Register mobile number is removed since aadhar will have rigister number
          //         /* registerMobilealert.showError(context, user.message,
          //             UserNumberEditTextController.text, encryptedval);*/
          //
          //         customalert.showError(context, user.message, user.txn,
          //             UserNumberEditTextController.text, encryptedval);
          //       } else {
          //         // Show alert dialog
          //         print("transaction id");
          //         print(user.toString());
          //         customalert.showError(context, user.message, user.txn,
          //             UserNumberEditTextController.text, encryptedval);
          //         // Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);
          //       }
          //     } else if (user.ErrorMessage != null) {
          //       progressDialog?.dismiss();
          //       final snackBar = SnackBar(
          //           content: Text(user.ErrorMessage!),
          //           backgroundColor: Colors.deepOrange);
          //       ScaffoldMessenger.of(context).showSnackBar(snackBar);
          //     } else {
          //       progressDialog?.dismiss();
          //       Fluttertoast.showToast(
          //           msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
          //     }
          //
          //     /* Fluttertoast.showToast(
          //     msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
          //   } else {
          //     progressDialog?.dismiss();
          //     final snackBar =
          //         SnackBar(content: Text("No Internet, Check Connectivity!"));
          //     ScaffoldMessenger.of(context).showSnackBar(snackBar);
          //   }
          // });
        }
      } else {
        final snackBar = SnackBar(
            content: Text("No Internet, Check Connectivity!"),
            backgroundColor: Colors.deepOrange);
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validatGuestLoginsubmit() async {
    // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
    await connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        setState(() {
          guestloginRequestModel?.usernameval = "NTRVST";
        });
        progressDialog?.showMaterial(
            title: "Authenticating", message: "Please wait");

        GuestLoginResponseModel user =
            await apiService.submitGuestlogin(guestloginRequestModel!);

        if (user.uhid != null) {
          progressDialog?.dismiss();
          accesstokenValue = user.accessToken;
          useridvalue = user.uhid;

          /*prefs = await SharedPreferences.getInstance();
          prefs.setString('check_loggedin', "NO");*/
          await UserSecureStorage.setIfLogged("NO");

          /* tokenprefs = await SharedPreferences.getInstance();
          tokenprefs.setString('Access_token', user.accessToken);*/
          await UserSecureStorage.setTokenvalue(user.accessToken!);

          /*uhidprefs = await SharedPreferences.getInstance();
          uhidprefs.setString('uhid_Value', user.uhid);*/
          await UserSecureStorage.setUserUHIDval(user.uhid!);

          /*userNameprefs = await SharedPreferences.getInstance();
          userNameprefs.setString('userName_Value', user.userName);*/
          await UserSecureStorage.setUsernameval(user.userName!);

          /*userCardNumprefs = await SharedPreferences.getInstance();
          userCardNumprefs.setString('userCardNum_Value', user.wapCardNo);*/
          await UserSecureStorage.setUserCardNumval(user.wapCardNo!);

          /* prefsforguestlogin = await SharedPreferences.getInstance();
          prefsforguestlogin.setString('check_Guestloggedin', "YES");*/
          await UserSecureStorage.setIfGuestLogged("YES");

          await UserSecureStorage.setAppVersionval(user.apkVersion!);

          /*userPhotoFlagprefs = await SharedPreferences.getInstance();
          userPhotoFlagprefs.setString('userPhotoFlag_Value', user.photoflag);
          userPhotovalprefs = await SharedPreferences.getInstance();
          userPhotovalprefs.setString('userPhotoVal_Value', user.encodedString);*/

          print(user.userName);
          print(user.wapCardNo);

          /*  Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return LoginContinueWithNumberForOTPScreen("UhidorCardnumval", "encryptedval");
              },
            ),
          );*/

          /*  Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return LoginGetOTPwithUHIDAadhaarPhoneNoScreen(UserNumberEditTextController.text, PasswordEditTextController.text, "PhoneEditTextController" , "encryhouseHoldCardNoVal", "encryAadhaarCardNoVal");
              },
            ),
          );*/

          /*  Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return LoginVerifyUhidAadhaarScreen("UhidorCardnumval", "encryptedval" );
              },
            ),
          );*/

          /* Navigator.of(context).push(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return LoginVerifywithUHIDAadhaarPhoneNoScreen("UserNumberEditTextController", "PasswordEditTextController", "encryptedvalUHID" , "encryptedAadhar");
              },
            ),
          );*/

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) =>
                  NavigationHomeScreen("GuestHome"),
            ),
            (Route route) => false,
          );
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
}
