import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/models/investigation_details_main.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/DownloadImage/download_service.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/view_investigation_image.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

class ViewInvestigationsScreen extends StatefulWidget {
  String? caseid;
  ViewInvestigationsScreen({Key? key, this.caseid}) : super(key: key);

  @override
  _ViewInvestigationsScreenState createState() =>
      _ViewInvestigationsScreenState();
}

class _ViewInvestigationsScreenState extends State<ViewInvestigationsScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ExceptionHandle excep = new ExceptionHandle();
  List<GetInvestigationDetails> getinvestigationdetailsmainlist = [];
  GetInvestigationDetails getinvestigationdetails =
      new GetInvestigationDetails();
  CustomAlert customalertfortoken = new CustomAlert();
  String? ErrorMessage;
  String useridValue = "";
  String wapcardValue = "";
  // final url = "https://www.gardendesign.com/pictures/images/900x705Max/dream-team-s-portland-garden_6/paradiso-pink-mum-fall-flower-proven-winners_14469.jpg";

  // var url = "http://103.249.98.139/mHealth/ehfpatient/viewAttachment?storagePath=/NAS1-EHS-Production/Investigations/29-04-2019/2732236/TestsAttachments/1556537443294_P1.jpg";

  var url = "";

  String imageurl = "";
  Uint8List? _bytesImage;

  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();

    final prefcardnumbervalue =
        await UserSecureStorage.getUserCardNumval() ?? '';
    final prefuseridvalue = await UserSecureStorage.getUsername() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = prefuseridvalue;

      // wapcardValue = prefs.getString('userCardNum_Value') ?? '';
      wapcardValue = prefcardnumbervalue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    SizeConfig().init(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title:
              // Text("View Investigations"),

              Text(delegate!.ViewInvestigations),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]
          /*actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.logout,
                ),
                onPressed: () async {
                  prefs = await SharedPreferences.getInstance();
                  prefs.setString('check_loggedin', "NO");
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) => LoginScreen(),
                    ),
                        (Route route) => false,
                  );
                }),
          ]*/
          ),
      body: Material(
        child: FutureBuilder<dynamic>(
            future: apiService.getViewInvestigationsDetailslist(
                wapcardValue, widget.caseid!),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getinvestigationdetailsmainlist.isEmpty) {
                    getinvestigationdetailsmainlist =
                        snapshot.data.getinvestigationdetailsmainlist;
                    for (int i = 0;
                        i <
                            snapshot
                                .data.getinvestigationdetailsmainlist.length;
                        i++) {
                      getinvestigationdetails =
                          getinvestigationdetailsmainlist[i];
                    }
                  }
                } catch (_) {
                  excep = snapshot.data;

                  if (excep.ErrorMessage != null) {
                    ErrorMessage = excep.ErrorMessage;
                    Fluttertoast.showToast(
                        msg: ErrorMessage ?? "null",
                        toastLength: Toast.LENGTH_SHORT);
                    /*final snackBar = SnackBar(content: Text(ErrorMessage));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
                    return Container();
                  } else {
                    customalertfortoken.showError(context);
                    return Container();
                  }
                }

                getinvestigationdetailsmainlist =
                    snapshot.data.getinvestigationdetailsmainlist;
                for (int i = 0;
                    i < snapshot.data.getinvestigationdetailsmainlist.length;
                    i++) {
                  getinvestigationdetails = getinvestigationdetailsmainlist[i];

                  // url = 'http://103.249.98.139/mHealth/ehfpatient/viewAttachment?storagePath=' +  getinvestigationdetails.investDocName ;

                  // url = 'http://103.249.98.139/ysrahct/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetails.investDocLink ;

                  // Pre-Prod
                  // url = 'http://103.249.98.139/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[i].investDocLink ;

                  //  Pre-Prod using Domain Name
                  //  url = 'https://uat.ysraarogyasri.ap.gov.in/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[i].investDocLink ;

                  // Prod
                  //  url = 'http://115.124.110.171/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[i].investDocLink ;

                  // Prod Using Domain Name
                  // url = 'http://api-mob.ysraarogyasri.ap.gov.in/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[i].investDocLink ;

                  // Prod Using Domain Name -- After TDP Govt
                  url =
                      'https://api-mob.drntrvaidyaseva.ap.gov.in/DrNTRVaidyaSeva/asritpatient/viewAttachment?storagePath=' +
                          getinvestigationdetailsmainlist[i].investDocLink!;

                  var decoded = base64.decode(
                      getinvestigationdetails.investDoc != null
                          ? getinvestigationdetails.investDoc!
                          : "");

                  _bytesImage = Base64Decoder().convert(
                      getinvestigationdetails.investDoc != null
                          ? getinvestigationdetails.investDoc!
                          : "");
                  String string = String.fromCharCodes(_bytesImage!);

                  /*print("testing");
                  print(string);

                  print(getinvestigationdetails.investDoc != null ? getinvestigationdetails.investDoc : "");
                  print(decoded);*/

                  /* imageurl =  utf8.decode(base64.decode(getinvestigationdetails
                     .attachment != null ? getinvestigationdetails.attachment : "")
                 );*/
                }

                // REPLACE COLUMN WITH LISTVIEW IF U NEED FULL SCREEN CROLL
                return ListView(
                  children: <Widget>[
                    Visibility(
                      visible: getinvestigationdetailsmainlist.length > 0
                          ? true
                          : false,
                      child: Container(
                        child: ListView.builder(
                          physics: ScrollPhysics(),
                          // physics: const AlwaysScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: getinvestigationdetailsmainlist.length,
                          itemBuilder: (BuildContext context, int index) {
                            for (int i = 0;
                                i < getinvestigationdetailsmainlist.length;
                                i++) {
                              getinvestigationdetails =
                                  getinvestigationdetailsmainlist[i];
                            }

                            return Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.height *
                                          0.006,
                                  vertical: 0.0),
                              color: Colors.white,
                              child: Card(
                                color: Colors.blueGrey[50],
                                child: Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.006,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.006,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.006,
                                      top: MediaQuery.of(context).size.height *
                                          0.006),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.010,
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.015,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.0),
                                          width: double.infinity,
                                          // height: SizeConfig.blockSizeVertical * 15,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.005),
                                            color: Colors.white,
                                            border: Border.all(
                                              color: Colors.black26,
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.001,
                                            ),
                                          ),
                                          /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                          child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010),
                                                  child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          delegate!.CaseNo,
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .blue[900],
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.025),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                        Text(
                                                            getinvestigationdetails
                                                                        .caseNum !=
                                                                    null
                                                                ? getinvestigationdetailsmainlist[
                                                                        index]
                                                                    .caseNum!
                                                                : "NA",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black87,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.022),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis),
                                                      ]),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010),
                                                  child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          delegate
                                                              .InvestigationName,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getinvestigationdetails
                                                                      .investName !=
                                                                  null
                                                              ? getinvestigationdetailsmainlist[
                                                                      index]
                                                                  .investName!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                      ]),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                      right: 0,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.0,
                                                      bottom:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.010),
                                                  child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        Text(
                                                          delegate
                                                              .InvestigationRecord,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.blue,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                        Text(
                                                          getinvestigationdetails
                                                                      .investDocName !=
                                                                  null
                                                              ? getinvestigationdetailsmainlist[
                                                                      index]
                                                                  .investDocName!
                                                              : "NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black87,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                        ),
                                                      ]),
                                                ),
                                                Container(
                                                    margin: EdgeInsets.symmetric(
                                                        vertical: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.010,
                                                        horizontal:
                                                            MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                0.0),
                                                    alignment: Alignment.center,
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 0.0),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: <Widget>[
                                                          Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(
                                                                    MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.012),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment
                                                                        .centerLeft,
                                                                    end: Alignment.centerRight,
                                                                    stops: [
                                                                      0.5,
                                                                      0.9
                                                                    ],
                                                                    colors: [
                                                                      Colors
                                                                          .grey,
                                                                      Colors
                                                                          .grey
                                                                    ])),
                                                            alignment: Alignment
                                                                .center,
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 0.0),
                                                            // height:
                                                            // MediaQuery.of(context).size.height * 0.070,
                                                            child: TextButton(
                                                              onPressed:
                                                                  () async {
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              ViewInvestigationsImageScreen(
                                                                                investigationbase64image: getinvestigationdetails.investDoc != null ? getinvestigationdetailsmainlist[index].investDoc! : "",
                                                                              )),
                                                                );
                                                              },
                                                              child: Text(
                                                                  delegate!
                                                                      .View,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.026)),
                                                            ),
                                                          ),
                                                          Container(
                                                            key: Key(
                                                                "containertesting"),

                                                            /* margin: EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: MediaQuery.of(context).size.height * 0.132),*/
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(
                                                                    MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.012),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment
                                                                        .centerLeft,
                                                                    end: Alignment.centerRight,
                                                                    stops: [
                                                                      0.5,
                                                                      0.9
                                                                    ],
                                                                    colors: [
                                                                      Colors
                                                                          .green,
                                                                      Colors
                                                                          .green
                                                                    ])),
                                                            alignment: Alignment
                                                                .center,
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 0.0),
                                                            child: TextButton(
                                                              onPressed:
                                                                  () async {
                                                                final path =
                                                                    getinvestigationdetails
                                                                        .investDocLink;
                                                                print(path!
                                                                    .split(".")
                                                                    .last); //prints dart
                                                                String photoextension = "." +
                                                                    path
                                                                        .split(
                                                                            ".")
                                                                        .last;

                                                                final provider =
                                                                    Provider.of<
                                                                            DownloadService>(
                                                                        context,
                                                                        listen:
                                                                            false);
                                                                if (await provider
                                                                    .checkPermission()) {
                                                                  provider
                                                                      .downloadFile(
                                                                    context:
                                                                        context,

                                                                    // http://103.249.98.139/ysraarogyasri/asritpatient/viewAttachment?storagePath=/NAS4-AP-Production/Phase6/13022021/AP3679768/SpecialInvestigations/1613210324433_PP.jpg&houseHoldCardNo=JAP045301900395

                                                                    //Pre-Prod
                                                                    //     url: 'http://103.249.98.139/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[index].investDocLink + "&houseHoldCardNo=" + wapcardValue ,

                                                                    //Prod
                                                                    //   url: 'http://115.124.110.171/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[index].investDocLink + "&houseHoldCardNo=" + wapcardValue ,

                                                                    //Prod using Domain Name
                                                                    //  url: 'http://api-mob.ysraarogyasri.ap.gov.in/ysraarogyasri/asritpatient/viewAttachment?storagePath=' +  getinvestigationdetailsmainlist[index].investDocLink + "&houseHoldCardNo=" + wapcardValue ,

                                                                    //Prod using Domain Name -- After TDP Govt
                                                                    url: 'https://api-mob.drntrvaidyaseva.ap.gov.in/DrNTRVaidyaSeva/asritpatient/viewAttachment?storagePath=' +
                                                                        getinvestigationdetailsmainlist[index]
                                                                            .investDocLink! +
                                                                        "&houseHoldCardNo=" +
                                                                        wapcardValue,

                                                                    fileExtension:
                                                                        photoextension,

                                                                    /* utf8.decode(base64.decode(getinvestigationdetails
                                                                      .attachment !=
                                                                      null
                                                                      ? getinvestigationdetails
                                                                      .attachment
                                                                      : "")
                                                                  ),*/

                                                                    filename: getinvestigationdetailsmainlist[
                                                                            index]
                                                                        .investDocName!,
                                                                  );
                                                                }
                                                              },
                                                              child: Text(
                                                                  delegate
                                                                      .Download,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize: MediaQuery.of(context)
                                                                              .size
                                                                              .height *
                                                                          0.026)),
                                                            ),
                                                          ),
                                                        ])),
                                              ]),
                                        ),
                                      ]),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Visibility(
                      visible: getinvestigationdetailsmainlist.length > 0
                          ? false
                          : true,
                      child: Container(
                        padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.010,
                          right: MediaQuery.of(context).size.height * 0.010,
                          bottom: MediaQuery.of(context).size.height * 0.010,
                          top: MediaQuery.of(context).size.height * 0.010,
                        ),
                        child: SizedBox(
                            width: SizeConfig.blockSizeHorizontal * 95,
                            height: SizeConfig.blockSizeVertical * 6,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  vertical: MediaQuery.of(context).size.height *
                                      0.002,
                                  horizontal:
                                      MediaQuery.of(context).size.height *
                                          0.006,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    MediaQuery.of(context).size.height * 0.014,
                                  ),
                                ),
                                backgroundColor: Colors
                                    .blue, // Optional: Set your button color
                                foregroundColor:
                                    Colors.white, // Optional: Text/Icon color
                              ),
                              onPressed: () {},
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  Expanded(
                                    child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: <Widget>[
                                          Text(
                                            "NO Investigation Records Found",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ]),
                                  ),
                                ],
                              ),
                            )),
                      ),
                    ),
                  ],
                );
              }

              return Center(child: CircularProgressIndicator());
            }),
      ),
    );
  }
}
