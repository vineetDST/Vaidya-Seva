import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class CustomAlertDialog extends StatelessWidget {
  final AlertDialogType type;
  final String title;
  final String content;
  final Widget icon;
  final String buttonLabel;
  final TextStyle titleStyle = TextStyle(
      fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.bold);

  /* SharedPreferences prefs;
  SharedPreferences prefsforguestLogin;
  SharedPreferences prefsUserNameVal;
  SharedPreferences prefsCardNumVal;*/

  CustomAlertDialog(
      {Key? key,
      this.title = "Successful",
      required this.content,
      required this.icon,
      this.type = AlertDialogType.INFO,
      this.buttonLabel = "Ok"})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
        type: MaterialType.transparency,
        child: Container(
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
                icon ??
                    Icon(
                      _getIconForType(type),
                      color: _getColorForType(type),
                      size: 50,
                    ),
                const SizedBox(height: 10.0),
                Text(
                  title,
                  style: titleStyle,
                  textAlign: TextAlign.center,
                ),
                Divider(),
                Text(
                  content,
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
                      child: Text(buttonLabel,
                          style: TextStyle(color: Colors.white, fontSize: 20)),
                      onPressed: () async => {
                            /*prefs = await SharedPreferences.getInstance(),
                      prefs.setString('check_loggedin', "NO"),*/
                            await UserSecureStorage.setIfLogged("NO"),

                            /*prefsforguestLogin = await SharedPreferences.getInstance(),
                      prefsforguestLogin.setString('check_Guestloggedin', "NO"),*/
                            await UserSecureStorage.setIfGuestLogged("NO"),

                            /*prefsUserNameVal = await SharedPreferences.getInstance(),
                      prefsUserNameVal.setString('userName_Value', ""),*/
                            await UserSecureStorage.setUsernameval(""),

                            /*prefsCardNumVal = await SharedPreferences.getInstance(),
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
        ));
  }

  IconData _getIconForType(AlertDialogType type) {
    switch (type) {
      case AlertDialogType.WARNING:
        return Icons.warning;
      case AlertDialogType.SUCCESS:
        return Icons.check_circle;
      case AlertDialogType.ERROR:
        return Icons.error;
      case AlertDialogType.INFO:
      default:
        return Icons.info_outline;
    }
  }

  Color _getColorForType(AlertDialogType type) {
    switch (type) {
      case AlertDialogType.WARNING:
        return Colors.orange;
      case AlertDialogType.SUCCESS:
        return Colors.green;
      case AlertDialogType.ERROR:
        return Colors.red;
      case AlertDialogType.INFO:
      default:
        return Colors.blue;
    }
  }
}

enum AlertDialogType {
  SUCCESS,
  ERROR,
  WARNING,
  INFO,
}
