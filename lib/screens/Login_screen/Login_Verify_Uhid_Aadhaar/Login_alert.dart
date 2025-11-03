import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysraarogyasri_app/models/submit_uhid_aadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Continue_GetOTP_With_Number/Login_continue_with_number_for_otp.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/Custom_Alert_Login.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'LoginVerifyUhidAadhaar.dart';

class LoginAlert {
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  ProgressDialog? progressDialog;

  showError(context, messageval, txnval, UhidorCardnumval, encryptedval) async {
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
                "OTP Verification!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.height * 0.030,
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.005),
              Text(
                "OTP will be sent to Aadhar Registered Number",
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
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 24,
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.height * 0.024,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context, rootNavigator: true)
                            .pop('dialog');

                        /* Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (BuildContext context) {
                            return LoginVerifyUhidAadhaarScreen(UhidorCardnumval, encryptedval );
                          },
                        ),
                      );*/

                        /* Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => LoginVerifyUhidAadhaarScreen(UhidorCardnumval)),
                              (Route<dynamic> route) => false);*/
                      },
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.013,
                        right: MediaQuery.of(context).size.height * 0.003,
                        bottom: MediaQuery.of(context).size.height * 0.003,
                        top: MediaQuery.of(context).size.height * 0.003),
                    height: SizeConfig.blockSizeVertical * 7,
                    // width: 130.0,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .secondary, // Replaces `color`
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),

                      child: Text(
                        'Continue',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.height * 0.024,
                        ),
                      ),
                      onPressed: () async {
                        progressDialog = ProgressDialog(
                            context: context, barrierDismissible: false);

                        // Navigator.of(context, rootNavigator: true).pop('dialog');
                        connectivityservice
                            .checkconnectivity()
                            .then((intenet) async {
                          if (intenet != null && intenet) {
                            /*customalert.showError(context, "user.message", "UhidorCardnumval");
              Fluttertoast.showToast(msg: "Show Alert", toastLength: Toast.LENGTH_SHORT);*/

                            progressDialog?.showMaterial(
                                title: "Processing", message: "Please wait");

                            // Navigator.of(context, rootNavigator: true).pop('dialog');
                            print("Before User ");
                            SubmitUHIDAadhaarResponseModel user =
                                await apiService.submitUserID(encryptedval);

                            print("Continue user : ${user.toString()}");
                            // print("user.message : ${user.message}");
                            // print("user.ErrorMessage : ${user.ErrorMessage}");

                            if (user.message != null) {
                              progressDialog?.dismiss();

                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return LoginContinueWithNumberForOTPScreen(
                                        user.txn ?? '',
                                        UhidorCardnumval,
                                        encryptedval);
                                  },
                                ),
                              );

                              /*
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          LoginContinueWithNumberForOTPScreen(UhidorCardnumval)),
                                  (Route<dynamic> route) => false);*/

                              // Show alert dialog
                              Fluttertoast.showToast(
                                  msg: user.message!,
                                  toastLength: Toast.LENGTH_LONG);
                            } else if (user.ErrorMessage != null) {
                              progressDialog?.dismiss();

                              Fluttertoast.showToast(
                                  msg: user.ErrorMessage!,
                                  toastLength: Toast.LENGTH_SHORT);
                            } else {
                              progressDialog?.dismiss();
                              Fluttertoast.showToast(
                                  msg: "In-Valid User",
                                  toastLength: Toast.LENGTH_SHORT);
                            }

                            /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
                          } else {
                            progressDialog?.dismiss();

                            Fluttertoast.showToast(
                                msg: "No Internet, Check Connectivity!",
                                toastLength: Toast.LENGTH_SHORT);
                          }
                        });
                      },
                      // color: Theme.of(context).accentColor,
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
