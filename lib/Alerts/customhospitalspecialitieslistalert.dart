import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/models/getspecialitiesbasedonHId.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';

class CustomHospitalsSpecialitiesListAlert {
  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = new ExceptionHandle();

  List<GetSpecialitiesBasedonHId> getspecialitiesmainbasedonhid = [];
  GetSpecialitiesBasedonHId? getspecialitiesbasedonhid;
  String? ErrorMessage;

  showSpecialities(
      context, String hospitalid, String param1, String param2) async {
    await Future.delayed(Duration(microseconds: 1));

    showDialog(
        // barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return FutureBuilder<dynamic>(
              future: apiService.getSpecialitylistbasedonHId(hospitalid),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  try {
                    if (snapshot.data.getspecialitiesbasedonhid.isEmpty) {
                      getspecialitiesmainbasedonhid =
                          snapshot.data.getspecialitiesbasedonhid;
                      for (int i = 0;
                          i < snapshot.data.getspecialitiesbasedonhid.length;
                          i++) {
                        getspecialitiesbasedonhid =
                            getspecialitiesmainbasedonhid[i];
                      }
                    }
                  } catch (_) {
                    excep = snapshot.data;

                    if (excep.ErrorMessage != null) {
                      ErrorMessage = excep.ErrorMessage;
                      Fluttertoast.showToast(
                          msg: ErrorMessage ?? "null",
                          toastLength: Toast.LENGTH_LONG);
                      /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
                      return Container();
                    } else {
                      customalert.showError(context);
                      return Container();
                    }
                  }

                  getspecialitiesmainbasedonhid =
                      snapshot.data.getspecialitiesbasedonhid;
                  if (getspecialitiesmainbasedonhid.isEmpty) {
                    Fluttertoast.showToast(
                        msg: "No Specialities For this Hospital",
                        toastLength: Toast.LENGTH_SHORT);
                    Navigator.of(context, rootNavigator: true).pop();
                    return Container();
                  } else {
                    for (int i = 0;
                        i < snapshot.data.getspecialitiesbasedonhid.length;
                        i++) {
                      getspecialitiesbasedonhid =
                          getspecialitiesmainbasedonhid[i];
                    }
                  }

                  return AlertDialog(
                    contentPadding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.005,
                        right: MediaQuery.of(context).size.height * 0.005,
                        top: MediaQuery.of(context).size.height * 0.005,
                        bottom: MediaQuery.of(context).size.height * 0.005),
                    backgroundColor: Colors.white,
                    content: SingleChildScrollView(
                      child: Container(
                        width: double.maxFinite,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Container(
                              // height:MediaQuery.of(context).size.height * 0.090 ,
                              width: double.infinity,
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.0,
                                top: MediaQuery.of(context).size.height * 0.00,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.00,
                                right: MediaQuery.of(context).size.height * 0.0,
                              ),
                              padding: EdgeInsets.all(
                                  MediaQuery.of(context).size.height * 0.0),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.005),
                                color: Colors.white,
                              ),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.005,
                                            ),
                                            child: Text(
                                              param1,
                                              style: TextStyle(
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.030,
                                                  color: Color(0xff2169B2),
                                                  fontWeight: FontWeight.bold),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Container(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.040,
                                            padding: EdgeInsets.only(
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.0,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.00,
                                            ),
                                            child: GestureDetector(
                                              onTap: () {
                                                // Navigator.of(context, rootNavigator: true).pop('dialog');
                                              },
                                              child: FloatingActionButton.small(
                                                //<-- SEE HERE
                                                backgroundColor:
                                                    Color(0xff5C6B81),
                                                elevation: 0,
                                                onPressed: () {
                                                  Navigator.of(context,
                                                          rootNavigator: true)
                                                      .pop('dialog');
                                                },
                                                child: Icon(
                                                  Icons.close_rounded,
                                                  size: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.032,
                                                  color: Colors.white,
                                                ),
                                              ),

                                              /* ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(120.0),
                                      child: SvgPicture.asset(
                                          "assets/noun_gg_2305781.svg",
                                          width: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.040),
                                    ),*/
                                            ),
                                          ),
                                        ]),
                                  ]),
                            ),
                            Container(
                              margin: EdgeInsets.all(
                                  MediaQuery.of(context).size.height * 0.00),
                              padding: EdgeInsets.only(
                                top: MediaQuery.of(context).size.height * 0.00,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.010,
                                right:
                                    MediaQuery.of(context).size.height * 0.010,
                                left:
                                    MediaQuery.of(context).size.height * 0.005,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.025),
                                color: Colors.white,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                // mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    param2,
                                    style: TextStyle(
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.022,
                                        color: Color(0xff445063),
                                        fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.left,
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.000,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.00),
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.000,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.00),
                                    height: MediaQuery.of(context).size.height *
                                        0.012,
                                    child: Divider(
                                      thickness:
                                          MediaQuery.of(context).size.height *
                                              0.002,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.0,
                                      color: Colors.grey.withOpacity(.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height:
                                  MediaQuery.of(context).size.height * 0.340,
                              child: ListView.builder(
                                // scrollDirection: Axis.horizontal,
                                // shrinkWrap: true,
                                itemCount: getspecialitiesmainbasedonhid.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.0,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    // height: MediaQuery.of(context).size.height * 0.340,
                                    margin: EdgeInsets.only(
                                        top: 0,
                                        bottom: 0,
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.007),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                margin: EdgeInsets.only(
                                                    left: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.00,
                                                    right:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010,
                                                    top: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.000,
                                                    bottom:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.00),
                                                child: ClipOval(
                                                  child: Container(
                                                    padding: EdgeInsets.all(
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003),
                                                    color: Colors.green,
                                                    child: Icon(Icons.check,
                                                        color: Colors.white,
                                                        size: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  getspecialitiesmainbasedonhid[
                                                                  index]
                                                              .specialityName !=
                                                          null
                                                      ? getspecialitiesmainbasedonhid[
                                                              index]
                                                          .specialityName!
                                                      : "No Specialities List Found",
                                                  textAlign: TextAlign.start,
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                      color: Color(0xff445063),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.026),
                                                ),
                                              ),
                                            ]),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  customalert.showError(context);
                  return Container();
                }

                return Center(child: CircularProgressIndicator());
              });
        });
  }
}
