import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class CustomAlert {
  final TextStyle titleStyle = TextStyle(
      fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.bold);
  /* SharedPreferences prefs;
  SharedPreferences prefsforguestLogin;
  SharedPreferences prefsUserNameVal;
  SharedPreferences prefsCardNumVal;
  SharedPreferences useridprefs;*/

  showError(context) async {
    await Future.delayed(Duration(microseconds: 1));
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            actions: <Widget>[
              Container(
                alignment: Alignment.center,
                child: Container(
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.black12,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SizedBox(height: 10.0),
                      Icon(
                        Icons.info_outline,
                        color: Colors.red,
                        size: 50,
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        "Session-Out",
                        style: titleStyle,
                        textAlign: TextAlign.center,
                      ),
                      Divider(
                        color: Colors.blue,
                        height: 5,
                      ),
                      Text(
                        "Please Login Once Again.",
                        style: TextStyle(color: Colors.black, fontSize: 20),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40.0),
                      Container(
                        // height: 200,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [0.5, 0.9],
                                colors: [Colors.black45, Colors.black45])),
                        child: TextButton(
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.all(5.0),
                            ),
                            child: Text("OK",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 20)),
                            onPressed: () async => {
                                  /* useridprefs =await SharedPreferences.getInstance(),
                              useridprefs.setString('user_id', ""),*/
                                  await UserSecureStorage.setUsername(""),

                                  /* prefs = await SharedPreferences.getInstance(),
                              prefs.setString('check_loggedin', "NO"),*/
                                  await UserSecureStorage.setIfLogged("NO"),

                                  /* prefsforguestLogin = await SharedPreferences.getInstance(),
                              prefsforguestLogin.setString('check_Guestloggedin', "NO"),*/
                                  await UserSecureStorage.setIfGuestLogged(
                                      "NO"),

                                  /*prefsUserNameVal = await SharedPreferences.getInstance(),
                              prefsUserNameVal.setString('userName_Value', ""),*/
                                  await UserSecureStorage.setUsernameval(""),

                                  /* prefsCardNumVal = await SharedPreferences.getInstance(),
                              prefsCardNumVal.setString('userCardNum_Value', ""),*/
                                  await UserSecureStorage.setUserCardNumval(""),
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          LoginScreen(),
                                    ),
                                    (Route route) => false,
                                  ),
                                }),
                      ),
                    ],
                  ),
                ),
              )
            ],
          );
        });
  }
}
