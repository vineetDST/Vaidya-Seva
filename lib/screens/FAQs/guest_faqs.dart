import 'package:ysraarogyasri_app/MyWidgets/FaqListItem.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';

import 'package:fluttertoast/fluttertoast.dart';

class GuestFAQsScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _GuestFAQsScreenState createState() => _GuestFAQsScreenState();
}

class _GuestFAQsScreenState extends State<GuestFAQsScreen> {
  int _selectedIndex = 0;

  bool isExpand = false;

  final GlobalKey expansionTileKey = GlobalKey();
  double? previousOffset;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  // GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  List<Map<dynamic, dynamic>>? list_faqs;
  final ScrollController _scrollController =
      ScrollController(initialScrollOffset: 50.0);

  @override
  void initState() {
    super.initState();

    list_faqs = [];
    for (var k = 1; k <= 15; k++) {
      Map map = Map();
      map.putIfAbsent(getTitle(k), () => getDescription(k));
      list_faqs?.add(map);
    }

    list_faqs?.map((s) {}).map((list) => list);

    // .toList();
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        bottomOpacity: 0.0,
        elevation: 0.0,
        title: Text(
          delegate!.FAQs,
          // Text("FAQs",
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        // leading: Icon(Icons.menu),
        // backgroundColor: Colors.redAccent,

        /*actions: <Widget>[
            IconButton(
                icon: SvgPicture.asset("assets/home2.svg",
                    width: MediaQuery.of(context).size.height * 0.040), onPressed: () => {

              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                builder: (BuildContext context) => NavigationHomeScreen("GuestHome"),), (Route route) => false,),
            }),
          ]*/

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
        child: Container(
          color: Colors.blue,
          child: Container(
            padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.005,
              right: MediaQuery.of(context).size.height * 0.005,
              bottom: MediaQuery.of(context).size.height * 0.00,
              top: MediaQuery.of(context).size.height * 0.012,
            ),
            margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.00,
              right: MediaQuery.of(context).size.height * 0.00,
              bottom: MediaQuery.of(context).size.height * 0.00,
              top: MediaQuery.of(context).size.height * 0.0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
                topLeft:
                    Radius.circular(MediaQuery.of(context).size.height * 0.018),
              ),
              color: Colors.white,
            ),
            child: Scrollbar(
                // isAlwaysShown: true,
                //   thumbVisibility: true,
                controller: _scrollController,
                child: ListView(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.00,
                    right: MediaQuery.of(context).size.height * 0.00,
                    bottom: MediaQuery.of(context).size.height * 0.020,
                    top: MediaQuery.of(context).size.height * 0.00,
                  ),
                  children: <Widget>[
                    // for(int index = 0; index < list_faqs.length; index++)
                    for (final map in list_faqs!)
                      for (final keys in map.keys)
                        for (final values in map.values)
                          ListItem(keys, values, list_faqs!.length),

                    /*   ListView(
        children: <Widget>[

        // for(int index = 0; index < list_faqs.length; index++)
        for(final map in list_faqs)
          for(final keys in map.keys)
        for(final values in map.values)

    // ListItem(keys, values, list_faqs.length ),





                  Padding(

                    padding: (isExpand) ?  EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.012,
                      right: MediaQuery.of(context).size.height * 0.012,
                      bottom: MediaQuery.of(context).size.height * 0.0,
                      top: MediaQuery.of(context).size.height * 0.012,
                    ) :
                    EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.012,
                      right: MediaQuery.of(context).size.height * 0.012,
                      bottom: MediaQuery.of(context).size.height * 0.022,
                      top: MediaQuery.of(context).size.height * 0.0,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Color(0xFFEFF7FF),
                          borderRadius: (!isExpand)
                              ? BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.008))
                              : BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.008)),
                          border: Border.all(color: Colors.blue,
                          )),
                      child: ExpansionTile(
                        key:expansionTileKey,
                        onExpansionChanged: (value) {
                          setState(() {
                            isExpand = value;
                          });

                          */ /*if (value) previousOffset = _scrollController.offset;
            _scrollToSelectedContent(value, previousOffset, 0, expansionTileKey);*/ /*
                        },
                        title: Container(
                            width: double.infinity,
                            child: Text(
                              keys,
                              style: TextStyle(fontSize: (isExpand) ?
                              MediaQuery.of(context).size.height * 0.022 :
                              MediaQuery.of(context).size.height * 0.022 ,
                                  color: (isExpand) ? Color(0xFF2169B2): Color(0xFF445063)

                              ),
                            )),
                        trailing: (isExpand) ? Icon(Icons.remove, size: MediaQuery.of(context).size.height * 0.042,
                            color: Color(0xFF2169B2)
                        )
                            : Icon(Icons.add, size: MediaQuery.of(context).size.height * 0.042,
                            color: Color(0xFF445063)),

                        */ /* onExpansionChanged: (value) {
            setState(() {
              isExpand = value;
            });
          },*/ /*

                        children: [
                          // for (final item in listItem)
                          Padding(
                            padding:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.005),
                            */ /*child: InkWell(
                              onTap: () {
                                Scaffold.of(context).showSnackBar(SnackBar(
                                    backgroundColor: Colors.grey[300],
                                    duration: Duration(microseconds: 500),
                                    content: Text(
                                        "Selected Item $this.widget.headerTitle " + keys)));
                              },*/ /*
                              child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.all(Radius.circular(4)),
                                      border: Border.all(color: Colors.grey[300])),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      values,
                                      style: TextStyle(
                                          color: Color(0xFF5C6B81)
                                      ),
                                    ),
                                  )),
                            ),
                          // )
                        ],
                      ),
                    ),
                  )*/
                  ],
                )),
          ),
        ),
      ),
      bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black,
                blurRadius: 0,
              ),
            ],
          ),
          child: BottomNavigationBar(
            //backgroundColor: Colors.blue,
            unselectedItemColor: Colors.black,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/homebottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Home,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/hospitalbottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Hospitals,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/nearbybottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.Nearby,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.00,
                          right: MediaQuery.of(context).size.height * 0.00,
                          bottom: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.00),
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/contactbottombar.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: delegate!.ContactUs,
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.height * 0.050,
                      height: MediaQuery.of(context).size.height * 0.050,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/104bottom.png"),
                              fit: BoxFit.cover)),
                    ),
                    // Text(delegate!.Nearby)
                  ],
                ),
                label: '104',
              ),
            ],
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.black,
            selectedFontSize: 12,
            onTap: _onItemTapped,
          )),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 0) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHome"),
          ),
          (Route route) => false,
        );
      } else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestHospitals"),
          ),
          (Route route) => false,
        );
      } else if (selected == 2) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestNearBy"),
          ),
          (Route route) => false,
        );
      } else if (selected == 3) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("GuestContactUs"),
          ),
          (Route route) => false,
        );
      } else if (selected == 4) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Guest104"),
          ),
          (Route route) => false,
        );
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      // Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      print(selected);
    });
  }

  String? getTitle(int title) {
    switch (title) {
      case 1:
        return "Q. What is Dr NTR Vaidya Seva Scheme ?";
      case 2:
        return "Q. How much of Financial coverage is provided under the scheme?";

      case 3:
        return "Q. Who are the beneficiaries under the scheme ?";
      case 4:
        return "Q. What are the ailments identified for which I can get treatment under Dr NTR Vaidya Seva Scheme ?";

      case 5:
        return "Q. How to know that I am suffering from these diseases?";
      case 6:
        return "Q. What about coverage for other diseases?";

      case 7:
        return "Q. What will be the role of Government hospitals?";
      case 8:
        return "Q. Who is implementing the programme?";

      case 9:
        return "Q. Who is paying the premium?";
      case 10:
        return "Q. Is there any enrollment to be done to avail the benefits?";

      case 11:
        return "Q. Can all the Hospitals in the state provide treatment under the scheme?";
      case 12:
        return "Q. Is there any person who will help me in the hospitals?";

      case 13:
        return "Q. How Can I recognize Vaidya Mithra?";
      case 14:
        return "Q. What are the other services provided by Vaidya Mithra?";

      case 15:
        return "Q. How can I avail the benefits under the scheme?";
    }
  }

  String? getDescription(int title) {
    switch (title) {
      case 1:
        return "Dr NTR Vaidya Seva Scheme is a unique health scheme being implemented by State Government of Andhra Pradesh through Dr NTR Vaidya Seva Trust. The scheme provides financial assistance to UHID families to meet the catastrophic health needs.";

      case 2:
        return "The scheme provides coverage up to 25 lakhs for each family per year.";

      case 3:
        return "All the UHID families identified by UHID issued by Civil Supplies Department are eligible. All the people whose photo and name appear on Health Card / UHID card and suffering from identified diseases are eligible for availing treatment under the scheme.";

      case 4:
        return "Serious diseases affecting Heart, Kidney, Cancer, Brain, Burns and accident cases etc., are covered under the scheme. A total of 3257 Surgeries / Therapies in 30 systems are covered under the Dr NTR Vaidya Seva Scheme. The list of these Surgeries / Therapies is available with PHC Doctors and Network Hospitals.";

      case 5:
        return "The common symptoms are enlisted in the Brochure on Dr NTR Vaidya Seva provided to all the UHID families. You may approach any of the PHC or Government Hospital near to you to know about your disease. You may contact Vaidya Mithra at these hospitals for facilitation. You may also approach a Health Camp conducted by the Network Hospital. The 24 hour call centre with toll free number 104 also will guide you in this regard.";

      case 6:
        return "The existing Government Medical Infrastructure from PHC, CHC, Area Hospital, District Hospital and Specialty Hospitals can effectively provide free Treatment for other diseases.";

      case 7:
        return "Government Hospitals will continue to play a vital role in delivering free health care in other sectors such as Preventive Medicine, Primary health care, Secondary Health Care and tertiary care for the disease other than those in Dr NTR Vaidya Seva. They can also get empanelled to treat Dr NTR Vaidya Seva Cases wherever facilities are available and can plough back money from the scheme for their development. The PHC's and Area Hospital also act as referral points for the patients.";

      case 8:
        return "State Government through Dr NTR Vaidya Seva Trust is implementing the Programme.";

      case 9:
        return "The entire premium is paid by the Government of AP on behalf of the UHID families";
      case 10:
        return "No. There is no separate enrollment, all the UHID families holding valid UHID are automatically covered from the day of implementation of the scheme.";

      case 11:
        return "Cashless treatment under the scheme is provided to beneficiary in a Network Hospital. Trust after due verification of Infrastructure will empanel the hospital as a Network Hospital under the scheme. This is done to ensure quality treatment for the patient. The list of network hospitals with the specialties is available with Vaidya Mithra. You can also avail this information by calling toll free number 104.";

      case 12:
        return "Yes. A facilitator called Vaidya Mithra will be available in all these hospitals to register, facilitate the treatment and guide you for all the services. Vaidya Mithras are also available in PHC / CHC / Area Hospital / District Hospital and other government hospitals and in the Health camps to facilitate examination, screening and referral. Vidyamithras are also placed at network hospital to guide and facilitate cashless treatment in the network hospital.";

      case 13:
        return "Vaidya Mithras are provided with uniform apron for easy identification and placed at Dr NTR Vaidya Seva kiosk, a special help desk situated at reception in the hospital. The Vaidya Mithras in PHC / CHC will be available in the PHC / CHC during OP hours.";

      case 14:
        return "He / She receives you in the network hospital, counsels you, verifies your health card, takes the digital photograph of you, facilitates you for consultation with doctor and admission in the hospital. Facilitates the hospital to send proper pre-authorization for your surgery / treatment. He works in coordination with MEDCO for the above services. Vaidya Mithra will also counsel and follow-up the patient on the need of follow-up and available package for the same at the time of discharge.";

      case 15:
        return "You can avail the benefits of the scheme by approaching any PHC / CHC / Area Hospital / District Hospital or any of the government hospitals nearer to you or any health camp being conducted near your village with the UHID / Health Card and medical reports if any. You can also approach the any of the network hospital directly in case of Emergency.";
    }
  }
}
