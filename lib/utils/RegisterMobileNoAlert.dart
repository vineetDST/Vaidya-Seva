import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/models/submit_uhid_aadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Continue_GetOTP_With_Number/Login_continue_with_number_for_otp.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/Custom_Alert_Login.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/LoginVerifyUhidAadhaar.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';

class RegisterMobileNoAlert {
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  ProgressDialog? progressDialog;

  showError(context, messageval, UhidorCardnumval, encryptedval) async {
    SizeConfig().init(context);
    await Future.delayed(Duration(microseconds: 1));
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => CustomAlert(
        child: Padding(
          padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.020),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                "Registration!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.height * 0.030,
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.005),
              Text(
                messageval,
                // 'OTP will be sent on *****0560',
                style: TextStyle(
                  // fontWeight: FontWeight.w500,
                  color: Colors.black45,
                  fontSize: MediaQuery.of(context).size.height * 0.026,
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.025),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  Container(
                    height: SizeConfig.blockSizeVertical * 7,
                    // width: 130.0,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black, // Replaces `color`
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                      child: Text(
                        'UPDATE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: MediaQuery.of(context).size.height * 0.024,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return LoginVerifyUhidAadhaarScreen(
                                  UhidorCardnumval, encryptedval);
                            },
                          ),
                        );

                        /* Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => LoginVerifyUhidAadhaarScreen(UhidorCardnumval)),
                              (Route<dynamic> route) => false);*/
                      },
                      // color: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
