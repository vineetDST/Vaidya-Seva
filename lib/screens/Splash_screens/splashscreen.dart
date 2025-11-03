import 'dart:async';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/Splash_screens/splashscreen_two.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  startTimeout() {
    return Timer(Duration(seconds: 3), changeScreen);
  }

  changeScreen() async {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => SplashScreenTwo()),
        (Route<dynamic> route) => false);

    /* Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context){
           return SplashScreenTwo();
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
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.060,
        ),
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                      height: MediaQuery.of(context).size.height * 0.150,
                      width: MediaQuery.of(context).size.height * 0.150,
                      color: Colors.white,
                      child: new Image.asset(
                        'assets/aplogo.png',
                      )),
                  Container(
                      height: MediaQuery.of(context).size.height * 0.150,
                      width: MediaQuery.of(context).size.height * 0.150,
                      color: Colors.white,
                      child: new Image.asset(
                        'assets/ysrsplash.png',
                      )),
                ],
              ),
            ),
            Expanded(
              flex: 4,
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(120.0),
                  child: new Image.asset('assets/apcm.jpg', fit: BoxFit.fill)),
            ),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: MediaQuery.of(context).size.height * 0.040),
                  Text(
                    "ఉచిత సమాచారం కొరకు 104 కు ఫోన్ చెయ్యగలరు",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.024,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.040),
                  Text(
                    "Powered by",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Dr NTR Vaidya Seva Trust",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: Colors.blue[900],
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.050),
                  Text(
                    "@2024 Vaidya Seva , All rights reserved.",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.015,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
