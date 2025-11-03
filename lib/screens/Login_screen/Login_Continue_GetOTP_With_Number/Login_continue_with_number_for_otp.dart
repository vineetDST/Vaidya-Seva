import 'package:ysraarogyasri_app/models/get_EJPIdByScannedCardNum.dart';
import 'package:ysraarogyasri_app/models/login_bean.dart';
import 'package:ysraarogyasri_app/models/login_request_bean.dart';
import 'package:ysraarogyasri_app/models/submit_loginwithOtp_request_bean.dart';
import 'package:ysraarogyasri_app/models/submit_loginwithOtp_response_bean.dart';
import 'package:ysraarogyasri_app/models/submit_uhid_aadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/BarCode_scan/barcode_scan_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/Login_alert.dart';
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
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class LoginContinueWithNumberForOTPScreen extends StatefulWidget {
  final String txnval;
  final String houseHoldCardNoVal;
  final String encryptedval;
  LoginContinueWithNumberForOTPScreen(
      this.txnval, this.houseHoldCardNoVal, this.encryptedval,
      {Key? key})
      : super(key: key);

  @override
  LoginContinueWithNumberForOTPScreenState createState() =>
      LoginContinueWithNumberForOTPScreenState();
}

class LoginContinueWithNumberForOTPScreenState
    extends State<LoginContinueWithNumberForOTPScreen> {
  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  SubmitLoginWithOTPRequestModel? loginWithOTPRequestModel;
  TextStyle style17forfotter =
      new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black54);
  bool hidePassword = true;

  TextEditingController UserNumberEditTextController = TextEditingController();
  TextEditingController PasswordEditTextController = TextEditingController();
  TextEditingController Otp1stdigitTextController = TextEditingController();
  TextEditingController Otp2nddigitTextController = TextEditingController();
  TextEditingController Otp3rddigitTextController = TextEditingController();
  TextEditingController Otp4thdigitTextController = TextEditingController();
  TextEditingController Otp5thdigitTextController = TextEditingController();
  TextEditingController Otp6thdigitTextController = TextEditingController();

  LoginAlert customalert = new LoginAlert();

  String qrCodeResult = "Not Yet Scanned";

  List SchemeTypeList = [
    "Employee/Pensioner",
    "Journalist",
  ];
  String? myschemetype;
  String? accesstokenValue;
  String? useridvalue;
  String? encryptedStringval;

  /*SharedPreferences prefs;
  SharedPreferences prefsforguestlogin;
  SharedPreferences tokenprefs;
  SharedPreferences useridprefs;
  SharedPreferences userNameprefs;
  SharedPreferences uhidprefs;
  SharedPreferences userCardNumprefs;*/

  FocusNode? pin2FocusNode;
  FocusNode? pin3FocusNode;
  FocusNode? pin4FocusNode;
  FocusNode? pin5FocusNode;
  FocusNode? pin6FocusNode;
  int timerval = 1;

  @override
  void initState() {
    super.initState();
    pin2FocusNode = FocusNode();
    pin3FocusNode = FocusNode();
    pin4FocusNode = FocusNode();
    pin5FocusNode = FocusNode();
    pin6FocusNode = FocusNode();
    loginWithOTPRequestModel = new SubmitLoginWithOTPRequestModel();
    setState(() {
      UserNumberEditTextController.text = widget.houseHoldCardNoVal;
      encryptedStringval = widget.encryptedval;
    });
  }

  @override
  void dispose() {
    super.dispose();
    pin2FocusNode?.dispose();
    pin3FocusNode?.dispose();
    pin4FocusNode?.dispose();
    pin5FocusNode?.dispose();
    pin6FocusNode?.dispose();
  }

  void nextField(String value, FocusNode focusNode) {
    if (value.length == 1) {
      focusNode.requestFocus();
    }
  }

  Row buildTimer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TweenAnimationBuilder(
            tween: Tween(begin: 30.0, end: 0.0),
            duration: Duration(seconds: 30),
            builder: (_, value, child) {
              if (value.toInt() != 0) {
                // print(value.toInt());
                timerval = value.toInt();
              }

              return Text(
                "00:${value.toInt()}",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height * 0.025,
                  color: Colors.black54,
                  // fontWeight: FontWeight.bold
                ),
              );
            }),
      ],
    );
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

                      /*  SizedBox(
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
                            "Enter UHID or Aadhar No",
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
                            left: MediaQuery.of(context).size.height * 0.025,
                            right: MediaQuery.of(context).size.height * 0.025,
                            bottom: MediaQuery.of(context).size.height * 0.040),
                        child: new TextFormField(
                          readOnly: true,
                          controller: UserNumberEditTextController,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(15),
                            FilteringTextInputFormatter.allow(
                                RegExp('[a-zA-Z0-9]'))
                          ],
                          textCapitalization: TextCapitalization.characters,
                          style: TextStyle(color: Colors.black54),
                          keyboardType: TextInputType.emailAddress,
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
                            hintText: "Enter Number*",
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
                            /* prefixIcon: Icon(
                              Icons.credit_card,
                              color: Colors.black45,
                            ),*/
                          ),
                        ),
                      ),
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

                      // OtpForm(),

                      Container(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.00,
                          left: MediaQuery.of(context).size.height * 0.040,
                          right: MediaQuery.of(context).size.height * 0.040,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                autofocus: true,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp1stdigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) {
                                  nextField(value, pin2FocusNode!);
                                },
                              ),
                            ),
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                focusNode: pin2FocusNode,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp2nddigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) =>
                                    nextField(value, pin3FocusNode!),
                              ),
                            ),
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                focusNode: pin3FocusNode,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp3rddigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) =>
                                    nextField(value, pin4FocusNode!),
                              ),
                            ),

                            // 4
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                focusNode: pin4FocusNode,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp4thdigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) =>
                                    nextField(value, pin5FocusNode!),
                              ),
                            ),

                            // 5
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                focusNode: pin5FocusNode,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp5thdigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) =>
                                    nextField(value, pin6FocusNode!),
                              ),
                            ),

                            // for 6
                            SizedBox(
                              width: SizeConfig.blockSizeHorizontal * 13,
                              child: TextFormField(
                                focusNode: pin6FocusNode,
                                // obscureText: true,
                                style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.034),
                                controller: Otp6thdigitTextController,

                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(1),
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9]'))
                                ],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: new InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.fromLTRB(
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                    MediaQuery.of(context).size.height * 0.012,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[200],
                                  hintStyle: TextStyle(color: Colors.white70),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.015),
                                    borderSide:
                                        BorderSide(color: Colors.lightBlue),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                        Radius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.015)),
                                    borderSide:
                                        BorderSide(color: Colors.white70),
                                  ),
                                ),
                                onChanged: (value) {
                                  if (value.length == 1) {
                                    pin6FocusNode?.unfocus();
                                    // Then you need to check is the code is correct or not
                                  }
                                },
                              ),
                            ),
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
                                stops: [0.5, 0.9],
                                colors: [Colors.white, Colors.white])),
                        margin: new EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.050,
                            right: MediaQuery.of(context).size.height * 0.050,
                            top: MediaQuery.of(context).size.height * 0.050,
                            bottom: MediaQuery.of(context).size.height * 0.030),
                        // alignment: Alignment.center,
                        /*width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,*/

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            buildTimer(),

                            /*  Padding(
                              padding: new EdgeInsets.only(
                                top:  MediaQuery.of(context).size.height * 0.015,
                                  left: MediaQuery.of(context).size.height * 0.0,
                                  right: MediaQuery.of(context).size.height * 0.0,
                                  bottom: MediaQuery.of(context).size.height * 0.010),
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  "00:19",
                                  style: TextStyle(
                                    fontSize:
                                    MediaQuery.of(context).size.height * 0.025,
                                    color: Colors.blue[300],
                                    // fontWeight: FontWeight.bold
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),*/

                            Container(
                              padding: EdgeInsets.only(
                                  left:
                                      MediaQuery.of(context).size.height * 0.00,
                                  right: 0,
                                  top: MediaQuery.of(context).size.height * 0.0,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.010),
                              child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      "Didn't recieve code?",
                                      style: TextStyle(
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025,
                                        color: Colors.black54,
                                        // fontWeight: FontWeight.bold
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        validateentriesatResendsubmit();
                                        // validateentriesatsubmitforGuest();

                                        // Fluttertoast.showToast(msg: "Clicked on Forgot Password ", toastLength: Toast.LENGTH_SHORT);
                                      },
                                      child: Padding(
                                        padding: new EdgeInsets.only(
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.0,
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.010,
                                            right: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.0,
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.0),
                                        child: Text(
                                          "Resend",
                                          style: TextStyle(
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor: Colors.blue[300],
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.026,
                                              color: Colors.blue[900],
                                              fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ]),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.050,
                          top: MediaQuery.of(context).size.height * 0.010,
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
                          child: Text("LOGIN",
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
              msg: 'Please Enter UHID or Aadhaar No',
              toastLength: Toast.LENGTH_LONG);
        } else if (Otp1stdigitTextController.text == "" ||
            Otp1stdigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 1st OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else if (Otp2nddigitTextController.text == "" ||
            Otp2nddigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 2nd OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else if (Otp3rddigitTextController.text == "" ||
            Otp3rddigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 3rd OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else if (Otp4thdigitTextController.text == "" ||
            Otp4thdigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 4th OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else if (Otp5thdigitTextController.text == "" ||
            Otp5thdigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 5th OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else if (Otp6thdigitTextController.text == "" ||
            Otp6thdigitTextController.text == null) {
          Fluttertoast.showToast(
              msg: "Please Enter 6th OTP Digit",
              toastLength: Toast.LENGTH_SHORT);
        } else {
          /* setState(() {
            loginWithOTPRequestModel.cardnum = UserNumberEditTextController.text;
            loginWithOTPRequestModel.actionty = "login";
            loginWithOTPRequestModel.otpval = "OTPval";
          });*/
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Authenticating", message: "Please wait");

              SubmitLoginWithOTPResponseModel user =
                  await apiService.submitloginwithOtp(
                      widget.encryptedval,
                      Otp1stdigitTextController.text +
                          Otp2nddigitTextController.text +
                          Otp3rddigitTextController.text +
                          Otp4thdigitTextController.text +
                          Otp5thdigitTextController.text +
                          Otp6thdigitTextController.text,
                      widget.txnval);

              print("User:-- ${user.toString()}");

              if (user.cardNumber != null) {
                progressDialog?.dismiss();
                accesstokenValue = user.accessToken;
                // useridvalue = user.userId;

                /*prefs = await SharedPreferences.getInstance();
                prefs.setString('check_loggedin', "YES");*/
                await UserSecureStorage.setIfLogged("YES");

                /* tokenprefs = await SharedPreferences.getInstance();
                tokenprefs.setString('Access_token', user.accessToken);*/
                await UserSecureStorage.setTokenvalue(user.accessToken!);

                /*useridprefs = await SharedPreferences.getInstance();
                useridprefs.setString('user_id', "LoggedInUser");*/
                await UserSecureStorage.setUsername("LoggedInUser");

                /*userNameprefs = await SharedPreferences.getInstance();
                 userNameprefs.setString('userName_Value', user.userName);*/

                await UserSecureStorage.setUsernameval(user.userName?? '');

                /*uhidprefs = await SharedPreferences.getInstance();
                uhidprefs.setString('uhid_Value', user.uhid);*/
                await UserSecureStorage.setUserUHIDval(user.uhid!);

                /*userCardNumprefs = await SharedPreferences.getInstance();
                userCardNumprefs.setString('userCardNum_Value', user.cardNumber);*/
                await UserSecureStorage.setUserCardNumval(user.cardNumber!);

                await UserSecureStorage.setAppVersionval(user.apkVersion!);

                // print(user.userName);
                print(user.cardNumber);

                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("Main"),
                  ),
                  (Route route) => false,
                );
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
        final snackBar =
            SnackBar(content: Text("No Internet, Check Connectivity!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validateentriesatResendsubmit() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (timerval != 1) {
          final snackBar = SnackBar(
              content: Text("Please wait, Your timer is 00:${timerval}"),
              backgroundColor: Colors.deepOrange);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          /*customalert.showError(context, "user.message", "UhidorCardnumval");
              Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);*/
          progressDialog?.showMaterial(
              title: "Processing", message: "Please wait");

          SubmitUHIDAadhaarResponseModel user =
              await apiService.submitUserID(widget.encryptedval);

          if (user.message != null) {
            progressDialog?.dismiss();

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return LoginContinueWithNumberForOTPScreen(widget.txnval,
                      UserNumberEditTextController.text, widget.encryptedval);
                },
              ),
            );

            // Show alert dialog
            Fluttertoast.showToast(
                msg: user.message!, toastLength: Toast.LENGTH_LONG);
          } else if (user.ErrorMessage != null) {
            progressDialog?.dismiss();

            Fluttertoast.showToast(
                msg: user.ErrorMessage!, toastLength: Toast.LENGTH_SHORT);
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
          }

          /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
        }
      } else {
        // progressDialog?.dismiss();

        Fluttertoast.showToast(
            msg: "No Internet, Check Connectivity!",
            toastLength: Toast.LENGTH_SHORT);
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
        final snackBar =
            SnackBar(content: Text("No Internet, Check Connectivity!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
