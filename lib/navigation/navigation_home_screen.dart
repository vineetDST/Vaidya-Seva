import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysraarogyasri_app/navigation/Components/home_drawer.dart';
import 'package:ysraarogyasri_app/screens/104/104.dart';
import 'package:ysraarogyasri_app/screens/104/guest104.dart';
import 'package:ysraarogyasri_app/screens/BoardOfTrustees/board_of_trustees_screen.dart';
import 'package:ysraarogyasri_app/screens/BoardOfTrustees/guest_board_of_trustees.dart';
import 'package:ysraarogyasri_app/screens/CardSearch/card_search_screen.dart';
import 'package:ysraarogyasri_app/screens/CaseSearch/case_search_screen.dart';
import 'package:ysraarogyasri_app/screens/ContactUs/contact_us_screen.dart';
import 'package:ysraarogyasri_app/screens/ContactUs/guest_contact_us.dart';
import 'package:ysraarogyasri_app/screens/FAQs/faqs_screen.dart';
import 'package:ysraarogyasri_app/screens/FAQs/guest_faqs.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/family_health_records_main.dart';
import 'package:ysraarogyasri_app/screens/Grievance/grievance_screen.dart';
import 'package:ysraarogyasri_app/screens/HealthCamp/guest_health_camp_main.dart';
import 'package:ysraarogyasri_app/screens/HealthCamp/health_camp_main.dart';
import 'package:ysraarogyasri_app/screens/Home/guest_home_screen.dart';
import 'package:ysraarogyasri_app/screens/Home/home_screen_main.dart';
import 'package:ysraarogyasri_app/screens/HospitalSearch/guest_hospital_search.dart';
import 'package:ysraarogyasri_app/screens/HospitalSearch/hospital_search_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/screens/MedicalReimbursement/medical_reimbursement_screen.dart';
import 'package:ysraarogyasri_app/screens/NearBy/guest_nearby_mainscreen.dart';
import 'package:ysraarogyasri_app/screens/NearBy/nearby_mainscreen.dart';
import 'package:ysraarogyasri_app/screens/ProcedureSearch/guest_procedure_search.dart';
import 'package:ysraarogyasri_app/screens/ProcedureSearch/procedure_search_screen.dart';
import 'package:ysraarogyasri_app/screens/SchemeBenefits/guest_scheme_benefits.dart';
import 'package:ysraarogyasri_app/screens/SchemeBenefits/pdf_api.dart';
import 'package:ysraarogyasri_app/screens/SchemeBenefits/scheme_benefits_screen.dart';
import 'package:ysraarogyasri_app/testing/infowindow.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

import 'Components/drawer_user_controller.dart';

class NavigationHomeScreen extends StatefulWidget {
  final String MenuType;
  NavigationHomeScreen(this.MenuType, {Key? key}) : super(key: key);

  int selectedIndex = 0;

  @override
  _NavigationHomeScreenState createState() => _NavigationHomeScreenState();
}

class _NavigationHomeScreenState extends State<NavigationHomeScreen> {
  Widget? screenView;

  DrawerIndex? drawerIndex;

  /*SharedPreferences prefs;
  SharedPreferences prefsforguestLogin;
  SharedPreferences prefsUserNameVal;
  SharedPreferences prefsCardNumVal;*/

  int _selectedIndex = 0;

  var path;
  File? file;

  @override
  void initState() {
    if (widget.MenuType == "Main") {
      drawerIndex = DrawerIndex.HOME;
      screenView = HomeScreen();
    } else if (widget.MenuType == "Home") {
      drawerIndex = DrawerIndex.HOME;
      screenView = HomeScreen();
    } else if (widget.MenuType == "104") {
      drawerIndex = DrawerIndex.HOME;
      screenView = OneZeroFourScreen();
    } else if (widget.MenuType == "Guest104") {
      drawerIndex = DrawerIndex.HOME;
      screenView = GuestOneZeroFourScreen();
    } else if (widget.MenuType == "NearBy") {
      drawerIndex = DrawerIndex.NearBy;
      screenView = NearByScreen();
    } else if (widget.MenuType == "GuestNearBy") {
      drawerIndex = DrawerIndex.GuestNearBy;
      screenView = GuestNearByScreen();
    } else if (widget.MenuType == "FamilyHealthRecords") {
      drawerIndex = DrawerIndex.FamilyHealthRecords;
      screenView = FamilyHealthRecordScreen();
    } else if (widget.MenuType == "GuestHome") {
      drawerIndex = DrawerIndex.GuestHOME;
      screenView = GuestHomeScreen();
    } else if (widget.MenuType == "Hospitals") {
      drawerIndex = DrawerIndex.HospitalSearch;
      screenView = HospitalSearchScreen();
    } else if (widget.MenuType == "GuestHospitals") {
      drawerIndex = DrawerIndex.GuestHospitalSearch;
      screenView = GuestHospitalSearchScreen();
    } else if (widget.MenuType == "CardSearch") {
      drawerIndex = DrawerIndex.CardSearch;
      screenView = CardSearchScreen();
    } else if (widget.MenuType == "CaseSearch") {
      drawerIndex = DrawerIndex.CaseSearch;
      screenView = CaseSearchScreen();
    } else if (widget.MenuType == "SchemeBenefits") {
      drawerIndex = DrawerIndex.SchemeBenefits;
      screenView = SchemeBenefitsScreen();
    } else if (widget.MenuType == "GuestSchemeBenefits") {
      drawerIndex = DrawerIndex.GuestSchemeBenefits;
      screenView = GuestSchemeBenefitsScreen();
    } else if (widget.MenuType == "HealthCamps") {
      drawerIndex = DrawerIndex.HealthCamps;
      screenView = HealthCampScreen();
    } else if (widget.MenuType == "GuestHealthCamps") {
      drawerIndex = DrawerIndex.GuestHealthCamps;
      screenView = GuestHealthCampScreen();
    } else if (widget.MenuType == "FAQs") {
      drawerIndex = DrawerIndex.FAQs;
      screenView = FAQsScreen();
    } else if (widget.MenuType == "GuestFAQs") {
      drawerIndex = DrawerIndex.GuestFAQs;
      screenView = GuestFAQsScreen();
    } else if (widget.MenuType == "ContactUs") {
      drawerIndex = DrawerIndex.ContactUs;
      screenView = ContactUsScreen();
    } else if (widget.MenuType == "GuestContactUs") {
      drawerIndex = DrawerIndex.GuestContactUs;
      screenView = GuestContactUsScreen();
    } else if (widget.MenuType == "BoardOfTrustees") {
      drawerIndex = DrawerIndex.BoardOfTrustees;
      screenView = BoardOfTrusttesScreen();
    } else if (widget.MenuType == "GuestBoardOfTrustees") {
      drawerIndex = DrawerIndex.GuestBoardOfTrustees;
      screenView = GuestBoardOfTrusttesScreen();
    }

    /*   else{
      drawerIndex = DrawerIndex.BoardOfTrustees;
      screenView =  TestingScreen();
    }*/
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // SystemChrome.setEnabledSystemUIOverlays([]);
    SizeConfig().init(context);
    return Material(
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: DrawerUserController(
            screenIndex: drawerIndex!,
            drawerWidth: SizeConfig.blockSizeHorizontal * 75,
            onDrawerCall: (DrawerIndex drawerIndexdata) {
              changeIndex(drawerIndexdata);
              //callback from drawer for replace screen as user need with passing DrawerIndex(Enum index)
            },
            screenView: screenView!, menuView: const SizedBox.shrink(),
            drawerIsOpen: (bool) {},
            //we replace screen view as we need on navigate starting screens like MyHomePage, HelpScreen, FeedbackScreen, etc...
          ),

          /* bottomNavigationBar: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.verified_user),
                label: 'Profile',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.amber[800],
            onTap: _onItemTapped,
          ),*/
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 1) {
        screenView = HomeScreen();
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      // print(selected);
    });
  }

  void changeIndex(DrawerIndex drawerIndexdata) async {
    final path = 'assets/schemebenefits.pdf';
    final file = await PDFApi.loadAsset(path);

    if (drawerIndex != drawerIndexdata) {
      drawerIndex = drawerIndexdata;
      if (drawerIndex == DrawerIndex.HOME) {
        setState(() {
          screenView = HomeScreen();
        });
      }
      if (drawerIndex == DrawerIndex.GuestHOME) {
        setState(() {
          screenView = GuestHomeScreen();
        });
      } else if (drawerIndex == DrawerIndex.FamilyHealthRecords) {
        setState(() {
          screenView = FamilyHealthRecordScreen();
        });
      } else if (drawerIndex == DrawerIndex.HospitalSearch) {
        setState(() {
          screenView = HospitalSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestHospitalSearch) {
        setState(() {
          screenView = GuestHospitalSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.CardSearch) {
        setState(() {
          screenView = CardSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.CaseSearch) {
        setState(() {
          screenView = CaseSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.NearBy) {
        setState(() {
          screenView = NearByScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestNearBy) {
        setState(() {
          screenView = GuestNearByScreen();
        });
      } else if (drawerIndex == DrawerIndex.MedicalReimbursement) {
        setState(() {
          screenView = MedicalReimbursementScreen();
        });
      } else if (drawerIndex == DrawerIndex.SchemeBenefits) {
        /* setState(() {
           Navigator.push(
             context,
             MaterialPageRoute(
                 builder: (context) => PDFViewerPage(file: file)),
           );
        });*/

        setState(() {
          // screenView = PDFViewerPage( file: file);
          screenView = SchemeBenefitsScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestSchemeBenefits) {
        setState(() {
          // screenView = PDFViewerPage( file: file);
          screenView = GuestSchemeBenefitsScreen();
        });
      } else if (drawerIndex == DrawerIndex.ProcedureSearch) {
        setState(() {
          screenView = ProcedureSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.Grievance) {
        setState(() {
          screenView = GrievanceScreen();
        });
      } else if (drawerIndex == DrawerIndex.HealthCamps) {
        setState(() {
          screenView = HealthCampScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestHealthCamps) {
        setState(() {
          screenView = GuestHealthCampScreen();
        });
      } else if (drawerIndex == DrawerIndex.FAQs) {
        setState(() {
          screenView = FAQsScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestFAQs) {
        setState(() {
          screenView = GuestFAQsScreen();
        });
      } else if (drawerIndex == DrawerIndex.ContactUs) {
        setState(() {
          screenView = ContactUsScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestProcedureSearch) {
        setState(() {
          screenView = GuestProcedureSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.ProcedureSearch) {
        setState(() {
          screenView = ProcedureSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestContactUs) {
        setState(() {
          screenView = GuestContactUsScreen();
        });
      } else if (drawerIndex == DrawerIndex.BoardOfTrustees) {
        setState(() {
          screenView = BoardOfTrusttesScreen();
        });
      } else if (drawerIndex == DrawerIndex.GuestBoardOfTrustees) {
        setState(() {
          screenView = GuestBoardOfTrusttesScreen();
        });
      } else if (drawerIndex == DrawerIndex.Logout) {
        setState(() async {
          /*prefs = await SharedPreferences.getInstance();
          prefs.setString('check_loggedin', "NO");*/
          await UserSecureStorage.setIfLogged("NO");

          /* prefsforguestLogin = await SharedPreferences.getInstance();
          prefsforguestLogin.setString('check_Guestloggedin', "NO");*/
          await UserSecureStorage.setIfGuestLogged("NO");

          /*prefsUserNameVal = await SharedPreferences.getInstance();
          prefsUserNameVal.setString('userName_Value', "");*/
          await UserSecureStorage.setUsernameval("");

          /*prefsCardNumVal = await SharedPreferences.getInstance();
          prefsCardNumVal.setString('userCardNum_Value', "");*/
          await UserSecureStorage.setUserCardNumval("");

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
            (Route route) => false,
          );
        });
      } else {
        //do in your way......
      }
    }
  }
}
