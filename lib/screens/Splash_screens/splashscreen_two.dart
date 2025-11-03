import 'dart:async';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Continue_GetOTP_With_Number/Login_continue_with_number_for_otp.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_GetOTP_With_Uhid_Aadhaar_PhoneNo/LoginGetOTPwithUHIDAadhaarPhoneNo.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/LoginVerifyUhidAadhaar.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_With_UHID_Aadhaar_Number/LoginVerifywithUHIDandAadhaarandPhoneNo.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class SplashScreenTwo extends StatefulWidget {
  @override
  _SplashScreenTwoState createState() => _SplashScreenTwoState();
}

class _SplashScreenTwoState extends State<SplashScreenTwo> {
  String? LoggedValue;
  String? LoggedGuestValue;

  startTimeout() {
    return Timer(Duration(seconds: 2), changeScreen);
  }

  changeScreen() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    print("changeScreen called");
    final prefUserLoggedInvalue = await UserSecureStorage.getIfLogged() ?? 'NO';
    final prefGuestUserLoggedInvalue =
        await UserSecureStorage.getIfGuestLogged() ?? 'NO';

    setState(() {
      LoggedValue = prefUserLoggedInvalue;
      LoggedGuestValue = prefGuestUserLoggedInvalue;

      /* LoggedValue = prefs.getString('check_loggedin') ?? 'NO' ;
      LoggedGuestValue = prefs.getString('check_Guestloggedin') ?? 'NO' ;*/
    });

    print("LoggedGuestValue:`$LoggedGuestValue`");
    print("LoggedValue:`$LoggedValue`");

    if (LoggedValue == "YES") {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (BuildContext context) => NavigationHomeScreen("Main"),
        ),
        (Route route) => false,
      );
    } else {
      if (LoggedGuestValue == "YES") {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHome"),
          ),
          (Route route) => false,
        );
      } else {
        /* Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => LoginScreen()),
                    (Route<dynamic> route) => false);*/

        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (Route<dynamic> route) => false);
      }
    }

    /* Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context){
           return LoginScreen();
        },
      ),
    );*/
  }

  @override
  void initState() {
    super.initState();
    startTimeout();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // Fixing App Orientation.
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

    return Material(
      type: MaterialType.transparency,
      child: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFB7E2FF),
          ],
        )),

        padding: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.060,
        ),
        // color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Container(),
            ),
            Expanded(
              flex: 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                      height: MediaQuery.of(context).size.height * 0.250,
                      width: MediaQuery.of(context).size.height * 0.250,
                      // color: Colors.white,
                      child: new Image.asset(
                        'assets/ysr.png',
                      )),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.020),
                  /* Text(
                    "ఆరోగ్యశ్రీ యాప్",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.024,
                        color: Colors.lightGreen[900],
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),*/
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: MediaQuery.of(context).size.height * 0.020),
                  Text(
                    "BENEFICIARIES FOR NTRVST",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Color(0xFF445063),
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  /* Text(
                    "For",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.024,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),*/

                  SizedBox(height: MediaQuery.of(context).size.height * 0.010),
                  Text(
                    "ఆరోగ్యశ్రీ యాప్",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Color(0xFF445063),
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  /*Text(
                    "(Aarogyasri Scheme)",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),*/
                  SizedBox(height: MediaQuery.of(context).size.height * 0.050),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                      height: MediaQuery.of(context).size.height * 0.100,
                      width: MediaQuery.of(context).size.height * 0.100,
                      // color: Colors.white,
                      child: new Image.asset(
                        'assets/aplogo.png',
                      )),
                  Text(
                    "Powered by : Dr NTR Vaidya Seva Trust ",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.020,
                        color: Color(0xFF5C6B81),
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.00,
                        right: MediaQuery.of(context).size.height * 0.00,
                        top: MediaQuery.of(context).size.height * 0.000,
                        bottom: MediaQuery.of(context).size.height * 0.00),
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.00,
                        right: MediaQuery.of(context).size.height * 0.00,
                        top: MediaQuery.of(context).size.height * 0.000,
                        bottom: MediaQuery.of(context).size.height * 0.00),
                    height: MediaQuery.of(context).size.height * 0.022,
                    child: Divider(
                      height: MediaQuery.of(context).size.height * 0.092,
                      color: Colors.grey.withOpacity(.6),
                    ),
                  ),
                  /* Text(
                    "Dr.YSR Aarogyasri Health Care Trust",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.blue[900],
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),*/
                ],
              ),
            ),

            /* Expanded(
              flex: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: MediaQuery.of(context).size.height * 0.120),
                  Text(
                    "Powered by",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Dr.YSR Aarogyasri Health Care Trust",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.blue[900],
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.050),
                ],
              ),
            ),*/

            Expanded(
              flex: 1,
              child: Text(
                "@2023 Dr NTR Vaidya Seva , All rights reserved.",
                style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.015,
                    color: Color(0xFF5C6B81),
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
