import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:ysraarogyasri_app/MyWidgets/MyWebView.dart';
import 'package:ysraarogyasri_app/models/logout_response.dart';
import 'package:ysraarogyasri_app/navigation/Components/app_theme_usedin_homedrawer.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/utils/ShareToOtherApp.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:ysraarogyasri_app/utils/constants.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart'; // or wherever your file is

import 'package:ysraarogyasri_app/MyWidgets/GooglePlayRating.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';
// import 'package:launch_review/launch_review.dart';
import 'package:in_app_review/in_app_review.dart';

/*
=========> Contains 1. HomeDrawer
                    2. DrawerIndex(ENUM)
                    3. DrawerList

*/

class HomeDrawer extends StatefulWidget {
  const HomeDrawer(
      {Key? key,
      required this.screenIndex,
      required this.iconAnimationController,
      required this.callBackIndex})
      : super(key: key);
  final AnimationController iconAnimationController;
  final DrawerIndex screenIndex;
  final Function(DrawerIndex) callBackIndex;

  @override
  _HomeDrawerState createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  List<DrawerList> drawerList = [];
  String useridValue = "";
  String userNameValue = "";
  String familyHeadphotoValue = "PlaceHolder";
  String? userPhotoFlag;

  String userCardNumValue = "";

  String uhidNumValue = "";
  String? locale;

  /*SharedPreferences prefsUserNameVal;
  SharedPreferences prefsCardNumVal;
  SharedPreferences prefsUhidNumVal;
  SharedPreferences prefsUserphotoflag;
  SharedPreferences prefsUserPhotoVal;*/

  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();

  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();

    final prefusernamevalue = await UserSecureStorage.getUsernameval() ?? '';
    final prefuserUHIDvalue = await UserSecureStorage.getUserUHIDval() ?? '';
    final prefcardnumbervalue =
        await UserSecureStorage.getUserCardNumval() ?? '';
    final prefuseridvalue = await UserSecureStorage.getUsername() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = prefuseridvalue;
      // userNameValue = prefs.getString('userName_Value') ?? '';
      userNameValue = prefusernamevalue;
      // userCardNumValue = prefs.getString('userCardNum_Value') ?? '';
      userCardNumValue = prefcardnumbervalue;
      // uhidNumValue = prefs.getString('uhid_Value') ?? '';
      uhidNumValue = prefuserUHIDvalue;
    });
  }

  void setdDrawerListArray() {
    setState(() {
      /* drawerList = <DrawerList>[
        DrawerList(
          index: DrawerIndex.HOME,
          labelName: 'Home',
          isAssetsImage: true,
          imageName: 'assets/home.svg',
        ),
        DrawerList(
          index: DrawerIndex.FamilyHealthRecords,
          labelName: 'Family Health Records',
          isAssetsImage: true,
          imageName: 'assets/family_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.SchemeBenefits,
          labelName: 'Scheme Benefits',
          isAssetsImage: true,
          imageName: 'assets/benefits_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.HospitalSearch,
          labelName: 'Hospital Search',
          isAssetsImage: true,
          imageName: 'assets/hospital_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.NearBy,
          labelName: 'Near By',
          isAssetsImage: true,
          imageName: 'assets/blood-bank1.svg',
        ),
        DrawerList(
          index: DrawerIndex.HealthCamps,
          labelName: 'Health Camps',
          isAssetsImage: true,
          imageName: 'assets/hccamp_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.FAQs,
          labelName: 'FAQs',
          isAssetsImage: true,
          imageName: 'assets/question_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.ContactUs,
          labelName: 'Contact Us',
          isAssetsImage: true,
          imageName: 'assets/contact_1.svg',
        ),
        DrawerList(
          index: DrawerIndex.BoardOfTrustees,
          labelName: 'Board Of Trustees',
          isAssetsImage: true,
          imageName: 'assets/trustee.svg',
        ),
       */ /* DrawerList(
          index: DrawerIndex.Logout,
          labelName: '  LogOut',
          icon: Icon(
            Icons.power_settings_new,
            color: Colors.red,
          ),
        ),*/ /*
      ];
*/

      if (useridValue == null ||
          useridValue == "" ||
          useridValue == "YSRAHCT") {
        drawerList = <DrawerList>[
          /*DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            isAssetsImage: true,
            imageName: 'assets/home2.svg',
          ),*/
          /* DrawerList(
             index: DrawerIndex.FamilyHealthRecords,
             labelName: 'Family Health Records',
             isAssetsImage: true,
             imageName: 'assets/family_1.svg',
           ),*/

          DrawerList(
            index: DrawerIndex.GuestHOME,
            // labelName: 'Home',
            labelName: Constants.HomeLabelName,
            isAssetsImage: true,
            imageName: 'assets/home2.svg',
          ),

          /* DrawerList(
            index: DrawerIndex.GuestBoardOfTrustees,
            // labelName: 'Board Of Trustees',
            labelName: Constants.BoardoftrusteesLabelName,
            isAssetsImage: true,
            imageName: 'assets/trustee.svg',
          ),*/

          DrawerList(
            index: DrawerIndex.GuestSchemeBenefits,
            // labelName: 'Scheme Coverage',
            labelName: Constants.SchemeCoverageLabelName,
            isAssetsImage: true,
            imageName: 'assets/benefits_1.svg',
          ),

          /*  DrawerList(
            index: DrawerIndex.GuestHealthCamps,
            // labelName: 'Health Camps',
            labelName: Constants.HealthCampsLabelName,
            isAssetsImage: true,
            imageName: 'assets/hccamp_1.svg',
          ),*/

          DrawerList(
            index: DrawerIndex.GuestHospitalSearch,
            // labelName: 'Hospital Search',

            labelName: Constants.HospitalLabelName,

            /* labelName: sellanvalue == "te"
                ? 'ఆసుపత్రులు'
                : 'Hospital Search',*/
            isAssetsImage: true,
            imageName: 'assets/hospital_1.svg',
          ),
          /*  DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/SearchCard.svg',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/CaseSearch.svg',
          ),*/
          DrawerList(
            index: DrawerIndex.GuestNearBy,
            // labelName: 'Near By',
            labelName: Constants.NearByLabelName,
            isAssetsImage: true,
            imageName: 'assets/blood-bank1.svg',
          ),

          /*DrawerList(
            index: DrawerIndex.HealthCamps,
            labelName: 'Health Camps',
            isAssetsImage: true,
            imageName: 'assets/hccamp_1.svg',
          ),*/

          DrawerList(
            index: DrawerIndex.GuestContactUs,
            // labelName: 'Contact Us',
            labelName: Constants.ContactusLabelName,
            isAssetsImage: true,
            imageName: 'assets/contact_1.svg',
          ),
          DrawerList(
            index: DrawerIndex.GuestFAQs,
            // labelName: 'FAQs',
            labelName: Constants.FAQsLabelName,
            isAssetsImage: true,
            imageName: 'assets/question_1.svg',
          ),
          /*DrawerList(
            index: DrawerIndex.GuestBoardOfTrustees,
            // labelName: 'Board Of Trustees',
            labelName: Constants.BoardoftrusteesLabelName,
            isAssetsImage: true,
            imageName: 'assets/trustee.svg',
          ),*/
          DrawerList(
            index: DrawerIndex.GuestProcedureSearch,
            labelName: Constants.ProcedureSearchLabelName,
            isAssetsImage: true,
            imageName: 'assets/ProcedureSearch.svg',
          ),

          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: Constants.ProcedureSearchLabelName,
            isAssetsImage: true,
            imageName: 'assets/ProcedureSearch.svg',
          ),*/

          /* DrawerList(
          index: DrawerIndex.Logout,
          labelName: '  LogOut',
          icon: Icon(
            Icons.power_settings_new,
            color: Colors.red,
          ),
        ),*/
        ];
      } else {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            // labelName: 'Home',
            labelName: Constants.HomeLabelName,
            isAssetsImage: true,
            imageName: 'assets/home2.svg',
          ),
          DrawerList(
            index: DrawerIndex.FamilyHealthRecords,
            // labelName: 'Family Health Records',
            labelName: Constants.FamilyHealthRecordsLabelName,
            isAssetsImage: true,
            imageName: 'assets/family_1.svg',
          ),
          DrawerList(
            index: DrawerIndex.HospitalSearch,
            /*labelName: sellanvalue == "te"
                ? 'ఆసుపత్రులు'
                : 'Hospital Search',*/
            // labelName: 'Hospital Search',
            labelName: Constants.HospitalLabelName,
            isAssetsImage: true,
            imageName: 'assets/hospital_1.svg',
          ),
          /*DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/SearchCard.svg',
          ),*/
          /* DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/CaseSearch.svg',
          ),*/
          DrawerList(
            index: DrawerIndex.NearBy,
            // labelName: 'Near By',
            labelName: Constants.NearByLabelName,
            isAssetsImage: true,
            imageName: 'assets/blood-bank1.svg',
          ),
          /*DrawerList(
            index: DrawerIndex.MedicalReimbursement,
            labelName: 'Medical Reimbursement',
            isAssetsImage: true,
            imageName: 'assets/MedicalReimbursement.svg',
          ),*/

          DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: Constants.ProcedureSearchLabelName,
            isAssetsImage: true,
            imageName: 'assets/ProcedureSearch.svg',
          ),

          /*  DrawerList(
            index: DrawerIndex.Grievance,
            labelName: 'Grievance',
            isAssetsImage: true,
            imageName: 'assets/Grievance_icon.svg',
          ),*/

          /*  DrawerList(
            index: DrawerIndex.HealthCamps,
            // labelName: 'Health Camps',
            labelName: Constants.HealthCampsLabelName,
            isAssetsImage: true,
            imageName: 'assets/hccamp_1.svg',
          ),*/
          DrawerList(
            index: DrawerIndex.FAQs,
            // labelName: 'FAQs',
            labelName: Constants.FAQsLabelName,
            isAssetsImage: true,
            imageName: 'assets/question_1.svg',
          ),
          DrawerList(
            index: DrawerIndex.SchemeBenefits,
            // labelName: 'Scheme Coverage',
            labelName: Constants.SchemeCoverageLabelName,
            isAssetsImage: true,
            imageName: 'assets/benefits_1.svg',
          ),
          DrawerList(
            index: DrawerIndex.ContactUs,
            // labelName: 'Contact Us',
            labelName: Constants.ContactusLabelName,
            isAssetsImage: true,
            imageName: 'assets/contact_1.svg',
          ),

          /* DrawerList(
            index: DrawerIndex.GuestBoardOfTrustees,
            // labelName: 'Board Of Trustees',
            labelName: Constants.BoardoftrusteesLabelName,
            isAssetsImage: true,
            imageName: 'assets/trustee.svg',
          ),*/

          DrawerList(
            index: DrawerIndex.BoardOfTrustees,
            // labelName: 'Board of Trustees(Trust)',
            labelName: Constants.BoardoftrusteesLabelName,
            isAssetsImage: true,
            imageName: 'assets/trustee.svg',
            // icon: Icon(
            //   Icons.power_settings_new,
            //   color: Colors.red,
            // ),
          ),
          /*DrawerList(
            index: DrawerIndex.Logout,
            labelName: '  LogOut',
            icon: Icon(
              Icons.power_settings_new,
              color: Colors.red,
            ),
          ),*/
        ];
      }
    });
  }

  void showSnackBarMessage(String? message, bool? colors) {
    if (scaffoldKey.currentContext != null) {
      ScaffoldMessenger.of(scaffoldKey.currentContext!).showSnackBar(
        SnackBar(
            content: Text(message!),
            behavior: SnackBarBehavior.floating, // optional
            duration: Duration(seconds: 3),
            backgroundColor: (colors == true || colors != null)
                ? Colors.deepOrange
                : Colors.black),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);
    locale = Intl.getCurrentLocale();
    print(locale);
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    SizeConfig().init(context);

    setdDrawerListArray();

    return Scaffold(
      resizeToAvoidBottomInset: false,

      /* appBar: PreferredSize(
        preferredSize: Size.fromHeight(MediaQuery.of(context).size.height * 0.103), // Set this height
        child:  Visibility(
          visible: userNameValue == "GUEST USER" ? true : false,
          child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Container(
                   height: MediaQuery.of(context).size.height * 0.140,
                  // color: Colors.blue[900],
                  width: double.infinity,
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.040),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF034180),
                            Color(0xFF2169B2),
                          ])),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        ListTile(
                          contentPadding: EdgeInsets.only(left: 0.0, right: 0.0),
                          leading: IconButton(
                            icon: Icon(Icons.account_circle_sharp,
                              size: MediaQuery.of(context).size.height * 0.040,
                              color: Colors.white,),
                          ),

                          title: Transform.translate(
                            offset: Offset(-16, 0),
                            child: Text('WELCOME GUEST', style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: MediaQuery.of(context).size.height * 0.020),),
                          ),

                          // subtitle: Text('This is Subtitle'),
                          trailing:  IconButton(
                              icon: Icon(Icons.logout_rounded,
                                color: Colors.white,
                              ),
                              // Image.asset('assets/Header_img.png', height: MediaQuery.of(context).size.height * 0.60),
                              onPressed: () async {
                                performLogoutAction();
                              }),
                        ),
                      ]
                  ),
                ),

                Divider(
                  height: 0,
                  indent: 0,
                  thickness: MediaQuery.of(context).size.height * 0.002,
                  color:  Color(0xFFB7E2FF),
                )
              ]
          ),
        ),
      ),*/

      backgroundColor: Colors.blue[300],
      body:

          /*Container(
     padding: EdgeInsets.only(
         left: MediaQuery.of(context).size.height * 0.000,
         right: MediaQuery.of(context).size.height * 0.000),

     decoration: BoxDecoration(
        color: Colors.blue[300],
        image: DecorationImage(
            image: AssetImage('assets/stretchedaplogo.png',  ),
            colorFilter: new ColorFilter.mode(Colors.blue[300].withOpacity(0.2), BlendMode.dstATop),
          alignment: Alignment.bottomCenter,
          fit: BoxFit.fitWidth,

        ),

    ),
    child:*/

          SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Only GuestUser Navigation Drawer header
            Visibility(
              visible: userNameValue == "GUEST USER" ? true : false,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      height: MediaQuery.of(context).size.height * 0.120,
                      // color: Colors.blue[900],
                      width: double.infinity,
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.040),
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                            Color(0xFF034180),
                            Color(0xFF2169B2),
                          ])),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            ListTile(
                              contentPadding: EdgeInsets.only(
                                  left: 0.0, right: 0.0, bottom: 0.0),
                              leading: IconButton(
                                icon: Icon(
                                  Icons.account_circle_sharp,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.white,
                                ),
                                onPressed: () {},
                              ),

                              /* Image.asset('assets/ysr.png',
                        height:  MediaQuery.of(context).size.height * 0.070,
                        width:  MediaQuery.of(context).size.height * 0.070,
                        // fit: BoxFit.cover
                      ),*/

                              title: Transform.translate(
                                offset: Offset(-16, 0),
                                child: Text(
                                  'WELCOME GUEST',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.020),
                                ),
                              ),

                              /*  Text('WELCOME GUEST', style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.height * 0.020),
                      ),*/

                              // subtitle: Text('This is Subtitle'),
                              trailing: IconButton(
                                  icon: Icon(
                                    Icons.logout_rounded,
                                    color: Colors.white,
                                  ),
                                  // Image.asset('assets/Header_img.png', height: MediaQuery.of(context).size.height * 0.60),
                                  onPressed: () async {
                                    performLogoutAction();
                                  }),
                            ),
                          ]),
                    ),
                    Divider(
                      height: 0,
                      indent: 0,
                      thickness: MediaQuery.of(context).size.height * 0.002,
                      color: Color(0xFFB7E2FF),
                    )
                  ]),
            ),

            // Only Logged In User Navigation Drawer header

            Visibility(
              visible: userNameValue == "GUEST USER" ? false : true,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      height: MediaQuery.of(context).size.height * 0.140,
                      // color: Colors.blue[900],
                      width: double.infinity,
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.040),
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                            Color(0xFF034180),
                            Color(0xFF2169B2),
                          ])),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: IconButton(
                                icon: Icon(
                                  Icons.account_circle_sharp,
                                  size: MediaQuery.of(context).size.height *
                                      0.040,
                                  color: Colors.white,
                                ),
                                onPressed: () {},
                              ),
                              title: Transform.translate(
                                offset: Offset(-16, 1),
                                child: Container(
                                  child: Text(
                                    Constants.UserNameLabelName != null &&
                                            Constants.UserNameLabelName != ""
                                        ? Constants.UserNameLabelName
                                        : "User Name",
                                    maxLines: 1,
                                    // overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.020),
                                  ),
                                ),
                              ),
                              subtitle: Transform.translate(
                                offset: Offset(-16, 0),
                                child: Container(
                                  child: Text(
                                    uhidNumValue != null && uhidNumValue != ""
                                        ? 'UHID : $uhidNumValue'
                                        : "NTRVST",
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.020),
                                  ),
                                ),
                              ),
                              trailing: IconButton(
                                  icon: Icon(
                                    Icons.logout_rounded,
                                    color: Colors.white,
                                  ),
                                  // Image.asset('assets/Header_img.png', height: MediaQuery.of(context).size.height * 0.60),
                                  onPressed: () async {
                                    performLogoutAction();
                                  }),
                            ),
                          ]),
                    ),
                    Divider(
                      height: 0,
                      indent: 0,
                      thickness: MediaQuery.of(context).size.height * 0.002,
                      color: Color(0xFFB7E2FF),
                    )
                  ]),
            ),

            Visibility(
              visible: userNameValue == "GUEST USER" ? true : false,
              child: Column(
                children: [
                  ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: drawerList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return inkwellForGuestDrawer(drawerList[index]);
                      }),
                ],
              ),
            ),

            Visibility(
              visible: userNameValue == "GUEST USER" ? true : false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.022,
                        right: MediaQuery.of(context).size.height * 0.003,
                        bottom: MediaQuery.of(context).size.height * 0.00,
                        top: MediaQuery.of(context).size.height * 0.030),
                    child: Text(
                      delegate!.otherinformaation,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.022,
                      ),
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.fade,
                    ),
                  ),
                  ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: <Widget>[
                        ListTile(
                          dense: true,
                          visualDensity: VisualDensity(vertical: -3),
                          onTap: () {
                            ShareToOtherApp.share();

                            // Share.share('test share');
                          },
                          leading: Icon(
                            Icons.share_rounded,
                            color: Colors.black,
                          ),
                          title: Text(
                            delegate!.share,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          visualDensity: VisualDensity(vertical: -3),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => WebViewContainer(
                                        Name: "About",
                                        weburl:
                                            "https://www.drntrvaidyaseva.ap.gov.in/")));
                          },
                          leading: Icon(
                            Icons.info_rounded,
                            color: Colors.black,
                          ),
                          title: Text(
                            delegate!.about,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          visualDensity: VisualDensity(vertical: -3),
                          // onTap: () {
                          //   // For Review.
                          //   LaunchReview.launch(
                          //       androidAppId:
                          //           "com.sritindiapvtltd.ysraarogyasri_app",
                          //       iOSAppId: '33443434');

                          //   // Navigator.push(context,MaterialPageRoute(builder: (context) => RateMyAppTestApp()));
                          // },
                          onTap: () async {
                            final InAppReview inAppReview =
                                InAppReview.instance;

                            try {
                              await inAppReview.openStoreListing(
                                appStoreId: '33443434', // required only for iOS
                              );
                            } catch (e) {
                              // Optional: handle error or show fallback
                              print("Could not open store listing: $e");
                            }
                          },
                          leading: Icon(
                            Icons.star,
                            color: Colors.black,
                          ),
                          title: Text(
                            delegate!.rating,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ]),
                ],
              ),
            ),

            Visibility(
              visible: userNameValue == "GUEST USER" ? false : true,
              child: Column(
                children: [
                  ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: drawerList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return inkwellForGuestDrawer(drawerList[index]);
                      }),
                ],
              ),
            ),

            Container(
              height: MediaQuery.of(context).size.height * 0.195,
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.0,
                  right: MediaQuery.of(context).size.height * 0.005,
                  top: MediaQuery.of(context).size.height * 0.000,
                  bottom: MediaQuery.of(context).size.height * 0.00),
              decoration: BoxDecoration(
                color: Colors.blue[300],
                image: DecorationImage(
                  image: AssetImage('assets/aplogo.png'),
                  colorFilter: new ColorFilter.mode(
                      Colors.blue[300]?.withOpacity(0.2) ??
                          Colors.blue.withOpacity(0.2),
                      BlendMode.dstATop),
                  // alignment: Alignment(-1, -0.5),
                  // This align it Center Left + a little bit up
                ),
              ),
            ),

/*
          Visibility(
            visible: userNameValue == "GUEST USER" ? false : true,
            child:
              Flexible(
                  child: ListView.separated(

                      padding: EdgeInsets.zero,
                      itemCount: drawerList.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          Divider(height: 1, color: Colors.white),
                      itemBuilder: (BuildContext context, int index) {
                        return inkwell(drawerList[index]);
                      }
                      )
              ),
          ),*/

            /* ListView.builder(
              // physics: ScrollPhysics(),
             physics:  BouncingScrollPhysics(),
              shrinkWrap: true,
              padding:  EdgeInsets.all(0.0),
              itemCount: drawerList.length,
              itemBuilder: (BuildContext context, int index) {
                return inkwell(drawerList[index]);
                // Divider();
              },
            ),*/

            /*Divider(
            height: SizeConfig.blockSizeVertical * 19,
            color: Colors.red,
          ),*/
          ],
        ),
      ),

      // ),

      bottomNavigationBar: userNameValue == "GUEST USER"
          ? Container(
              height: MediaQuery.of(context).size.height * 0.080,
              color: Colors.blue[300],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.0,
                        right: MediaQuery.of(context).size.height * 0.0,
                        top: MediaQuery.of(context).size.height * 0.000,
                        bottom: MediaQuery.of(context).size.height * 0.00),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF2169B2),
                          Color(0xFFFFFFFF),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Divider(
                      height: MediaQuery.of(context).size.height * 0.003,
                      // color: Colors.white
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      GestureDetector(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WebViewContainer(
                                      Name: "Privacy Policy",
                                      weburl:
                                          "https://www.drntrvaidyaseva.ap.gov.in/web/guest/copyright_policy")));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.0,
                              right: MediaQuery.of(context).size.height * 0.0,
                              top: MediaQuery.of(context).size.height * 0.000,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.00),
                          child: Text("PRIVACY POLICY",
                              style: new TextStyle(
                                color: Color(0xFFEFF7FF),
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.016,
                                // fontWeight: FontWeight.bold
                              )),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.010,
                            right: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.000,
                            bottom: MediaQuery.of(context).size.height * 0.00),
                        height: MediaQuery.of(context).size.height * 0.022,
                        child: VerticalDivider(
                          thickness: 2,
                          width: 20,
                          color: Color(0xFFEFF7FF),
                        ),
                      ),
                      VerticalDivider(
                        thickness: 12,
                        // width: 20,
                        color: Colors.white70,
                      ),
                      GestureDetector(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WebViewContainer(
                                      Name: "Terms and Conditions",
                                      weburl:
                                          "https://www.drntrvaidyaseva.ap.gov.in/web/guest/terms_conditions_use")));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.0,
                              right: MediaQuery.of(context).size.height * 0.0,
                              top: MediaQuery.of(context).size.height * 0.000,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.00),
                          child: Text("TERMS OF USE",
                              style: new TextStyle(
                                color: Color(0xFFEFF7FF),
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.016,
                                // fontWeight: FontWeight.bold
                              )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : Container(
              height: MediaQuery.of(context).size.height * 0.080,
              color: Colors.blue[300],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Container(
                    margin: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.0,
                        right: MediaQuery.of(context).size.height * 0.0,
                        top: MediaQuery.of(context).size.height * 0.000,
                        bottom: MediaQuery.of(context).size.height * 0.00),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF2169B2),
                          Color(0xFFFFFFFF),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Divider(
                      height: MediaQuery.of(context).size.height * 0.003,
                      // color: Colors.white
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      GestureDetector(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WebViewContainer(
                                      Name: "Privacy Policy",
                                      weburl:
                                          "https://www.drntrvaidyaseva.ap.gov.in/web/guest/copyright_policy")));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.0,
                              right: MediaQuery.of(context).size.height * 0.0,
                              top: MediaQuery.of(context).size.height * 0.000,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.00),
                          child: Text("PRIVACY POLICY",
                              style: new TextStyle(
                                color: Color(0xFFEFF7FF),
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.016,
                                // fontWeight: FontWeight.bold
                              )),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.010,
                            right: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.000,
                            bottom: MediaQuery.of(context).size.height * 0.00),
                        height: MediaQuery.of(context).size.height * 0.022,
                        child: VerticalDivider(
                          thickness: 2,
                          width: 20,
                          color: Color(0xFFEFF7FF),
                        ),
                      ),
                      VerticalDivider(
                        thickness: 12,
                        // width: 20,
                        color: Colors.white70,
                      ),
                      GestureDetector(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WebViewContainer(
                                      Name: "Terms and Conditions",
                                      weburl:
                                          "https://www.drntrvaidyaseva.ap.gov.in/web/guest/terms_conditions_use")));
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.0,
                              right: MediaQuery.of(context).size.height * 0.0,
                              top: MediaQuery.of(context).size.height * 0.000,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.00),
                          child: Text("TERMS OF USE",
                              style: new TextStyle(
                                color: Color(0xFFEFF7FF),
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.016,
                                // fontWeight: FontWeight.bold
                              )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

      /*  : Container(
        height: 60,
        color: Colors.blue[900],
        child: Column(
          children: <Widget>[
            ListTile(
              title: Text(
                // 'Sign Out',
                delegate!.SignOut,
                style: TextStyle(
                  fontFamily: AppTheme.fontName,
                  fontWeight: FontWeight.w600,
                  fontSize: MediaQuery.of(context).size.height * 0.025,
                  color: Colors.white,
                ),
                textAlign: TextAlign.left,
              ),
              trailing: Icon(
                Icons.power_settings_new,
                color: Colors.red,
              ),
              onTap: () async {
                performLogoutAction();

                */ /*SharedPreferences prefs = await SharedPreferences.getInstance();
                        SharedPreferences useridprefs = await SharedPreferences.getInstance();
                        prefs.setString('check_loggedin', "NO");
                        useridprefs.setString('user_id', "");
                        SharedPreferences prefsforguestLogin = await SharedPreferences.getInstance();
                        prefsforguestLogin.setString('check_Guestloggedin', "NO");

                        prefsUserNameVal = await SharedPreferences.getInstance();
                        prefsUserNameVal.setString('userName_Value', "");

                        prefsCardNumVal = await SharedPreferences.getInstance();
                        prefsCardNumVal.setString('userCardNum_Value', "");

                        prefsUserphotoflag = await SharedPreferences.getInstance();
                        prefsUserphotoflag.setString('userPhotoVal_Value', "");

                        prefsUserPhotoVal = await SharedPreferences.getInstance();
                        prefsUserPhotoVal.setString('userPhotoFlag_Value', "");

                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (BuildContext context) => LoginScreen(),),
                          (Route route) => false,);*/ /*
              },
            ),
            SizedBox(
              height: MediaQuery.of(context).padding.bottom,
            )

          ],
        ),
      ),*/
    );
  }

  Widget inkwell(DrawerList listData) {
    return Material(
      color: Colors.blue,
      child: InkWell(
        splashColor: Colors.grey.withOpacity(0.1),
        highlightColor: Colors.blue[900],
        onTap: () {
          navigationtoScreen(listData.index);
        },
        child: /*Stack(
          children: <Widget>[*/
            Container(
          padding: EdgeInsets.only(
              top: MediaQuery.of(context).size.height * 0.008,
              bottom: MediaQuery.of(context).size.height * 0.008),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: SizeConfig.blockSizeHorizontal * 1,
                      height: SizeConfig.blockSizeVertical * 7,

                      /* decoration: BoxDecoration(
                       color: widget.screenIndex == listData.index
                           ? Colors.blue
                          : Colors.transparent,
                       borderRadius: new BorderRadius.only(
                        topLeft: Radius.circular(0),
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(0),
                         bottomRight: Radius.circular(16),
                       ),
                     ),*/
                    ),
                    Padding(
                      padding: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.005),
                    ),
                    listData.isAssetsImage
                        ? Container(
                            width: SizeConfig.blockSizeHorizontal * 8,
                            height: SizeConfig.blockSizeVertical * 5,
                            child: SvgPicture.asset(listData.imageName),
                            // child: Image.asset(listData.imageName, color: widget.screenIndex == listData.index ? Colors.blue : AppTheme.nearlyBlack),
                          )
                        : Icon(listData.icon?.icon,
                            color: widget.screenIndex == listData.index
                                ? Colors.red
                                : Colors.red),
                    Padding(
                      padding: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.005),
                    ),
                    Text(
                      listData.labelName,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: locale != "en"
                            ? MediaQuery.of(context).size.height * 0.022
                            : MediaQuery.of(context).size.height * 0.024,
                        color: widget.screenIndex == listData.index
                            ? AppTheme.nearlyBlack
                            : Colors.white,
                      ),
                      textAlign: TextAlign.left,
                    ),

                    /*   Spacer(),
                    Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.0,
                        right: MediaQuery.of(context).size.height * 0.025,
                        top: MediaQuery.of(context).size.height * 0.005,
                        bottom: MediaQuery.of(context).size.height * 0.005),
                    child:

                listData.isAssetsImage ? Container(
                    width: SizeConfig.blockSizeHorizontal * 8,
                    height: SizeConfig.blockSizeVertical * 5,
                    child: SvgPicture.asset(listData.imageName),
                    // child: Image.asset(listData.imageName, color: widget.screenIndex == listData.index ? Colors.blue : AppTheme.nearlyBlack),
                  )
                      : Icon(listData.icon.icon,
                      color: widget.screenIndex == listData.index
                          ? Colors.red
                          : Colors.red),
            ),*/
                  ],
                ),
                Divider(
                  height: SizeConfig.blockSizeVertical * 1,
                  color: AppTheme.grey.withOpacity(.6),
                ),
              ]),
        ),
      ),
    );
  }

  Widget inkwellForGuestDrawer(DrawerList listData) {
    return Material(
      type: MaterialType.transparency,

      // color: Colors.blue[300],

      child: InkWell(
        splashColor: Colors.grey.withOpacity(0.1),
        highlightColor: Colors.blue[900],
        onTap: () {
          navigationtoScreen(listData.index);
        },
        child: Container(
          padding: EdgeInsets.only(
              top: MediaQuery.of(context).size.height * 0.008,
              bottom: MediaQuery.of(context).size.height * 0.008),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.010),
                    ),
                    Text(
                      listData.labelName,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: locale != "en"
                            ? MediaQuery.of(context).size.height * 0.019
                            : MediaQuery.of(context).size.height * 0.024,
                        color: widget.screenIndex == listData.index
                            ? AppTheme.nearlyBlack
                            : Colors.white,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.0,
                          right: MediaQuery.of(context).size.height * 0.025,
                          top: MediaQuery.of(context).size.height * 0.005,
                          bottom: MediaQuery.of(context).size.height * 0.005),
                      child: Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: Colors.white,
                        size: MediaQuery.of(context).size.height * 0.025,
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.015,
                      right: MediaQuery.of(context).size.height * 0.015,
                      top: MediaQuery.of(context).size.height * 0.000,
                      bottom: MediaQuery.of(context).size.height * 0.00),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF2169B2),
                        Color(0xFFFFFFFF),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Divider(
                    height: MediaQuery.of(context).size.height * 0.002,
                    // color: Colors.white
                  ),
                ),
              ]),
        ),
      ),
    );
  }

  Future<void> navigationtoScreen(DrawerIndex indexScreen) async {
    widget.callBackIndex(indexScreen);
  }

  void performLogoutAction() async {
    // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Signing Out", message: "Please wait");

        LogOutResponseModel user = await apiService.PerfrormLogOutAction();

        if (user.response != null) {
          /*SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString('check_loggedin', "NO");*/
          await UserSecureStorage.setIfLogged("NO");

          /*SharedPreferences useridprefs = await SharedPreferences.getInstance();
          useridprefs.setString('user_id', "");*/
          await UserSecureStorage.setUsername("");

          /*SharedPreferences prefsforguestLogin = await SharedPreferences.getInstance();
          prefsforguestLogin.setString('check_Guestloggedin', "NO");*/
          await UserSecureStorage.setIfGuestLogged("NO");

          /*prefsUserNameVal = await SharedPreferences.getInstance();
          prefsUserNameVal.setString('userName_Value', "");*/
          await UserSecureStorage.setUsernameval("");

          /*prefsCardNumVal = await SharedPreferences.getInstance();
          prefsCardNumVal.setString('userCardNum_Value', "");*/
          await UserSecureStorage.setUserCardNumval("");

          /* prefsUhidNumVal = await SharedPreferences.getInstance();
          prefsUhidNumVal.setString('uhid_Value', "");*/
          await UserSecureStorage.setUserUHIDval("");

          Constants.UserNameLabelName = "";

          /* prefsUserphotoflag = await SharedPreferences.getInstance();
          prefsUserphotoflag.setString('userPhotoVal_Value', "");

          prefsUserPhotoVal = await SharedPreferences.getInstance();
          prefsUserPhotoVal.setString('userPhotoFlag_Value', "");*/

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
            (Route route) => false,
          );
        } else if (user.error != null) {
          if (user.error == "invalid_token") {
            progressDialog?.dismiss();

            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (BuildContext context) => LoginScreen(),
              ),
              (Route route) => false,
            );
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: user.error!, toastLength: Toast.LENGTH_SHORT);
            /*final snackBar = SnackBar(content: Text("Sign-Out Failed, Try after some time"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
          }
        } else {
          progressDialog?.dismiss();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
            (Route route) => false,
          );

          // Fluttertoast.showToast(msg: "Session-Out", toastLength: Toast.LENGTH_SHORT);
        }

        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();

        // final snackBar =
        //     SnackBar(content: Text("No Internet, Check Connectivity!"));
        // ScaffoldMessenger.of(context).showSnackBar(snackBar);

        showSnackBarMessage("No Internet, Check Connectivity!", true);

        // Fluttertoast.showToast(msg: "No Internet, Check Connectivity!", toastLength: Toast.LENGTH_SHORT);
      }
    });
  }
}

enum DrawerIndex {
  HOME,
  GuestHOME,
  FamilyHealthRecords,
  SchemeBenefits,
  HospitalSearch,
  CardSearch,
  CaseSearch,
  NearBy,
  MedicalReimbursement,
  ProcedureSearch,
  Grievance,
  HealthCamps,
  FAQs,
  ContactUs,
  BoardOfTrustees,

  GuestHospitalSearch,
  GuestHealthCamps,
  GuestCardSearch,
  GuestCaseSearch,
  GuestNearBy,
  GuestSchemeBenefits,
  GuestFAQs,
  GuestContactUs,
  GuestBoardOfTrustees,
  GuestProcedureSearch,

  Logout

/*HOME,
Quality_Assessment,
Hospitals,
CardSearch,
CaseSearch,
NWH_Referral,
AasaraPatientBank,
Nam_Bedpatientvisit,
ProcedureSearch*/
}

class DrawerList {
  DrawerList({
    this.isAssetsImage = false,
    this.labelName = '',
    this.icon,
    required this.index,
    this.imageName = '',
  });

  String labelName;
  Icon? icon;
  bool isAssetsImage;
  String imageName;
  DrawerIndex index;
}
