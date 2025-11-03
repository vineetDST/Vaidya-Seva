import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/Login_Verify_Uhid_Aadhaar/Custom_Alert_Login.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';

class VersionAlert {
  ConnectivityService connectivityservice = ConnectivityService();
  ProgressDialog? progressDialog;

  showversionalert(context, messageval) async {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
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
                "APP UPDATE!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: MediaQuery.of(context).size.height * 0.028,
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
                        'NOT NOW',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: MediaQuery.of(context).size.height * 0.024,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context, rootNavigator: true)
                            .pop('dialog');
                      },
                      // color: Colors.black,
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
                        'UPDATE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: MediaQuery.of(context).size.height * 0.024,
                        ),
                      ),
                      onPressed: () async {
                        try {
                          launch("market://details?id=" +
                              "com.sritindiapvtltd.ysraarogyasri_app");
                        } on PlatformException catch (e) {
                          launch(
                              "https://play.google.com/store/apps/details?id=" +
                                  "com.sritindiapvtltd.ysraarogyasri_app");
                        } finally {
                          launch(
                              "https://play.google.com/store/apps/details?id=" +
                                  "com.sritindiapvtltd.ysraarogyasri_app");
                        }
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
