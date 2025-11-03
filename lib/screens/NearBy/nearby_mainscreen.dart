import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'package:location/location.dart';
import 'package:ysraarogyasri_app/Alerts/custom_alert_forallscreens.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/getspecialities.dart';
import 'package:ysraarogyasri_app/models/hospitalcountrylist.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';
import 'package:ysraarogyasri_app/models/nearbydistancelist.dart';
import 'package:ysraarogyasri_app/models/nearbyfacilitieslistmain.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/services/api_service.dart';
import 'package:ysraarogyasri_app/services/connectivity_service.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/testing/coffee_model.dart';
import 'package:ysraarogyasri_app/testing/custom_info_window.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';
import 'package:flutter/cupertino.dart';
// import 'package:simpleprogressdialog/simpleprogressDialog?.dart';
import 'package:ysraarogyasri_app/MyWidgets/progress_dialog.dart';
// import 'package:clippy_flutter/clippy_flutter.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NearByScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _NearByScreenScreenState createState() => _NearByScreenScreenState();
}

class _NearByScreenScreenState extends State<NearByScreen> {
  int _selectedIndex = 2;
  String mysFacilitytype = "hospitals";
  String? myselecteddistance;
  String? myselecteddistancesend;
  String? myselecteddistancesendwithoutspace;
  String? locale;

  List FacilityList = [
    "Blood Bank",
    "Hospitals",
    "Pharmacy",
  ];

  List distancelistmain = [
    "2 KM",
    "4 KM",
    "6 KM",
    "8 KM",
    "10 KM",
    "20 KM",
    "30 KM",
  ];

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<PopupMenuButtonState<int>> _key = GlobalKey();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  List<GetNearByOnclickMarkerDetails> getnearbyonclickmarkerdetailsmainlist =
      [];
  GetNearByOnclickMarkerDetails nearbymarkerdetailsobj =
      new GetNearByOnclickMarkerDetails();

  List<GetNearByDistanceList> distancelistmainres = [];
  GetNearByDistanceList? distancelistsfromres;

  ExceptionHandle excep = new ExceptionHandle();
  ProgressDialog? progressDialog;
  CustomAlert customalertfortoken = new CustomAlert();
  GoogleMapController? _controller;
  List<Marker> allMarkers = [];
  Set<Circle> _circles = HashSet<Circle>();
  static LatLng? latLng;
  bool loading = true;
  List<GetSpecialities> specialitieslistmain = [];
  GetSpecialities? getspecialities;

  List<GetNearByFacilityList> facilitieslistmain = [];
  GetNearByFacilityList? getfacilities;

  String? ErrorMessage;
  MapType _currentMapType = MapType.normal;

  CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  // CustomInfoWindowState customInfoWindow = CustomInfoWindowState();

  @override
  void initState() {
    getLocation();
    _setCircles();
    getSharedPrefs();
    // getMarkerDetails();
    super.initState();
  }

  @override
  void dispose() {
    _customInfoWindowController.dispose();
    super.dispose();
  }

  Future getSharedPrefs() async {
    setState(() {
      DoAPICallforDistanceLists();
    });
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      // print(currentLocation.latitude);
      // print(currentLocation.longitude);
      if (mounted) {
      setState(() {
        latLng = LatLng(currentLocation.latitude!, currentLocation.longitude!);
      });
      // print("getLocation:$latLng");
      _onAddMarkerButtonPressed(latLng!);
      loading = false;
    }});
  }

  void _onAddMarkerButtonPressed(LatLng latLng) {
    setState(() {
      allMarkers.add(Marker(
        markerId: MarkerId("111"),
        // position: latLng,
        position: LatLng(latLng!.latitude, latLng!.longitude),
        // position: LatLng(14.694136, 77.599190),
        icon: BitmapDescriptor.defaultMarker,
      ));
    });
  }
  StreamSubscription<LocationData>? _locationSubscription;

  // void _setCircles() async {
  //   var location = new Location();
  //   location.onLocationChanged.listen((currentLocation) {
  //     setState(() {
  //       _circles.add(
  //         Circle(
  //             circleId: CircleId("0"),
  //             center:
  //                 LatLng(currentLocation.latitude!, currentLocation.longitude!),
  //             // radius: 9000,
  //             strokeWidth: 2,
  //             fillColor: Color.fromRGBO(102, 51, 153, .5)),
  //       );
  //     });
  //     print("getLocation:$latLng");
  //     loading = false;
  //   });
  // }
  void _setCircles() {
    var location = Location();
    // 2. Assign the listener to the variable
    _locationSubscription = location.onLocationChanged.listen((currentLocation) {
      // 3. Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          latLng = LatLng(currentLocation.latitude!, currentLocation.longitude!);
          _circles.add(
            Circle(
                circleId: CircleId("0"),
                center: latLng!,
                strokeWidth: 2,
                fillColor: Color.fromRGBO(102, 51, 153, .5)),
          );
          loading = false;
        });
      }
      // print("getLocation:$latLng");
    });
  }

  static Future<void> openMap(double latitude, double longitude) async {
    String googleUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunch(googleUrl) != null) {
      await launch(googleUrl);
    } else {
      throw 'Could not open the map.';
    }
  }

  getMarkerDetails(
      GetNearByOnclickMarkerDetails nearbymarkerdetailsobjnew) async {
    double latitudeval = double.parse(nearbymarkerdetailsobjnew.latitude!);
    double longitudeval = double.parse(nearbymarkerdetailsobjnew.longitude!);

    allMarkers.add(Marker(
        markerId: MarkerId(nearbymarkerdetailsobjnew.name!),
        draggable: false,
        icon: await BitmapDescriptor.fromAssetImage(
            ImageConfiguration(size: Size(94, 94)), 'assets/hosp.png'),

        /*infoWindow: InfoWindow(
            title: nearbymarkerdetailsobjnew.name,
            snippet: nearbymarkerdetailsobjnew.district +
                " ,  " +
                nearbymarkerdetailsobjnew.category),*/

        /* onTap: () {
          */ /* Fluttertoast.showToast(
                msg: 'Clicked on Marker',
                toastLength: Toast.LENGTH_LONG);*/ /*

          */ /* _customInfoWindowController.addInfoWindow(
            <YOUR CUSTOM WIDGET>,
            _latLng,
            );*/ /*
        },*/

        onTap: () {
          _customInfoWindowController.addInfoWindow(
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.006,
                        right: MediaQuery.of(context).size.height * 0.006,
                        bottom: MediaQuery.of(context).size.height * 0.00,
                        top: MediaQuery.of(context).size.height * 0.006),
                    decoration: BoxDecoration(
                      color: Color(0xFFFBFCFC),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: ListView(

                        /*mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,*/
                        children: <Widget>[
                          UnconstrainedBox(
                            alignment: Alignment.topLeft,
                            child: Container(
                              margin: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.00,
                                top: MediaQuery.of(context).size.height * 0.00,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.00,
                                right:
                                    MediaQuery.of(context).size.height * 0.00,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      stops: [
                                        0.5,
                                        0.9
                                      ],
                                      colors: [
                                        Color(0xFF18A0FB),
                                        Color(0xFF18A0FB)
                                      ])),
                              height:
                                  // MAP UI .035 --> 0.055
                                  MediaQuery.of(context).size.height * 0.055,
                              width: MediaQuery.of(context).size.height * 0.120,
                              child: TextButton(
                                onPressed: () async {},
                                child: Text(
                                  nearbymarkerdetailsobjnew.category != null
                                      ? nearbymarkerdetailsobjnew.category!
                                      : "NA",
                                  style: TextStyle(
                                      color: Color(0xFFFFFFFF),
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.020),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.008,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.008,
                            ),
                            child: Text(
                              nearbymarkerdetailsobjnew.name != null
                                  ? nearbymarkerdetailsobjnew.name!
                                  : "NA",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF445063),
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.022),
                            ),
                          ),

                          /* Text(
                            nearbymarkerdetailsobjnew.category != null
                                ? nearbymarkerdetailsobjnew.category
                                : "NA",
                            style: TextStyle(
                                color: Color(0xFF445063),
                                fontSize:
                                MediaQuery
                                    .of(context)
                                    .size
                                    .height *
                                    0.020),
                          ),*/

                          Divider(
                            height: 0,
                            indent: 0,
                            thickness:
                                MediaQuery.of(context).size.height * 0.002,
                            color: Color(0xFFE7E7E7),
                          ),
                          Container(
                            // margin: EdgeInsets.only(left: width * 0.03),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                // SizedBox(width: width * 0.02), // give it width
                                Column(
                                  children: <Widget>[
                                    GestureDetector(
                                      onTap: () async {
                                        if (nearbymarkerdetailsobjnew.contact !=
                                            null) {
                                          // launch(('tel:{9482510560}'));
                                          launch(("tel:  " +
                                              nearbymarkerdetailsobjnew
                                                  .contact!));
                                        } else {
                                          Fluttertoast.showToast(
                                              msg: "Contact not Found",
                                              toastLength: Toast.LENGTH_SHORT);
                                        }

                                        // GetMithraContactNumber(displayfinallistmainaftersearch[index].hospId);
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.008,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.008,
                                        ),
                                        child: Chip(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(
                                                      MediaQuery.of(context).size.height *
                                                          0.008),
                                                  topLeft: Radius.circular(
                                                      MediaQuery.of(context).size.height *
                                                          0.008),
                                                  bottomLeft: Radius.circular(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.008),
                                                  bottomRight: Radius.circular(
                                                      MediaQuery.of(context).size.height * 0.008))),
                                          label: Text(
                                            nearbymarkerdetailsobjnew.contact !=
                                                    null
                                                ? nearbymarkerdetailsobjnew
                                                    .contact!
                                                : "NA",
                                            style: TextStyle(
                                              // decoration: TextDecoration.underline,
                                              fontWeight: FontWeight.w500,
                                              // decorationColor: Colors.blue,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022,
                                              color: Color(0xFF5C6B81),
                                              // fontWeight: FontWeight.bold
                                            ),
                                          ),
                                          avatar: Icon(
                                            Icons.call,
                                            color: Color(0xFF737F92),
                                          ),
                                          backgroundColor: Color(0xFFFBFCFC),
                                          /* side:  const BorderSide(color:  Color(0xFFCB0000),
                                                width: 0.0),*/
                                          padding: EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 10),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                GestureDetector(
                                  onTap: () {
                                    if (latitudeval != null &&
                                        longitudeval != null) {
                                      /*double latitudeval = double.parse(displayfinallistmainaftersearch[index].lattitude);
                                double longitudeval = double.parse(displayfinallistmainaftersearch[index].longtitude );*/

                                      openMap(latitudeval, longitudeval);
                                    } else {
                                      Fluttertoast.showToast(
                                          msg:
                                              'LatLng Not Found for this Hospital',
                                          toastLength: Toast.LENGTH_LONG);
                                    }
                                  },
                                  child: Container(
                                    padding: new EdgeInsets.only(
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.020,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.00),
                                    margin: new EdgeInsets.only(
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.00,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.00),
                                    alignment: Alignment.center,
                                    width: MediaQuery.of(context).size.height *
                                        0.050,
                                    height: MediaQuery.of(context).size.height *
                                        0.050,

                                    /*  decoration: BoxDecoration(
                                      border: Border.all(width: 2),
                                      shape: BoxShape.circle,
                                      // You can use like this way or like the below line
                                      //borderRadius: new BorderRadius.circular(30.0),
                                      color: Colors.lightBlue[300],
                                    ),*/

                                    child: Icon(
                                      Icons.directions,
                                      size: MediaQuery.of(context).size.height *
                                          0.056,
                                      color: Color(0xFF149019),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ]),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),

                // Triangle.isosceles(
                //   edge: Edge.BOTTOM,
                //   child: Container(
                //     color: Color(0xFFFBFCFC),
                //     width: 20.0,
                //     height: 10.0,
                //   ),
                // ),
              ],
            ),

            LatLng(latitudeval, longitudeval),

            // _latLng,
          );
        },
        position: LatLng(latitudeval, longitudeval)));
  }

  @override
  Widget build(BuildContext context) {
    final delegate = S.of(context);

    SizeConfig().init(context);
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    locale = Intl.getCurrentLocale();
    // print(locale);

    setState(() {
      if (locale != "en") {
        FacilityList = [
          "బ్లడ్ బ్యాంక్",
          "ఆసుపత్రులు",
          "ఫార్మసీ",
        ];
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          bottomOpacity: 0.0,
          elevation: 0.0,
          title: Text(delegate!.Nearbyfacility),

          // Text("Near By"),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            Visibility(
              visible: mysFacilitytype == "bloodbanks" ? true : false,
              child: Container(
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.008,
                  right: MediaQuery.of(context).size.height * 0.008,
                ),
                child: Chip(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          topLeft: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          bottomLeft: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          bottomRight: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008))),
                  label: Text('Blood Banks'),
                  avatar: Image.asset('assets/icon_tint.png'),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFCB0000), width: 0.0),
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                ),
              ),
            ),

            /*  Visibility(
              visible: mysFacilitytype == "hospitals" ? true : false,
              child:
              Container(
                margin: EdgeInsets.only(
                  left: MediaQuery
                      .of(context)
                      .size
                      .height * 0.008,
                  right: MediaQuery
                      .of(context)
                      .size
                      .height * 0.008,
                ),
                child:
                Chip(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.only(
                      topRight: Radius.circular(MediaQuery
                          .of(context)
                          .size
                          .height * 0.008),
                      topLeft: Radius.circular(MediaQuery
                          .of(context)
                          .size
                          .height * 0.008),
                      bottomLeft: Radius.circular(MediaQuery
                          .of(context)
                          .size
                          .height * 0.008),
                      bottomRight: Radius.circular(MediaQuery
                          .of(context)
                          .size
                          .height * 0.008))
                  ),
                  label: Text('Hospitals'),
                  avatar: Image.asset('assets/icon_hospital.png'),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF2169B2),
                      width: 0.0),
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                ),
              ),
            ),*/

            Visibility(
              visible: mysFacilitytype == "pharmacies" ? true : false,
              child: Container(
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.008,
                  right: MediaQuery.of(context).size.height * 0.008,
                ),
                child: Chip(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          topLeft: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          bottomLeft: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008),
                          bottomRight: Radius.circular(
                              MediaQuery.of(context).size.height * 0.008))),
                  label: Text('Pharmacy'),
                  avatar: Image.asset('assets/icon_Pills.png'),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF149019), width: 0.0),
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                ),
              ),
            ),

            /*  PopupMenuButton<int>(
              key: _key,
              itemBuilder: (context) {
                return <PopupMenuEntry<int>>[
                  PopupMenuItem(child: Text('Normal'), value: 0),
                  PopupMenuItem(child: Text('Satellite'), value: 1),
                  PopupMenuItem(child: Text('Terrain'), value: 2),
                  PopupMenuItem(child: Text('Hybrid'), value: 3),
                ];
              },

              onSelected: (result) {
                if (result == 0) {
                  setState(() {
                    _currentMapType =  MapType.normal;
                  });
                }
                else if(result == 1){
                  setState(() {
                    _currentMapType =  MapType.satellite;
                  });

                }
                else if(result == 2){

                  setState(() {
                    _currentMapType =  MapType.terrain;
                  });
                }
                else if(result == 3){

                  setState(() {
                    _currentMapType =  MapType.hybrid;
                  });
                }
              },

            ),*/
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
            future: apiService.getNearByFacilitylist(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getnearbyfacilitylist.isEmpty) {
                    facilitieslistmain = snapshot.data.getnearbyfacilitylist;
                    for (int i = 0;
                        i < snapshot.data.getnearbyfacilitylist.length;
                        i++) {
                      getfacilities = facilitieslistmain[i];
                    }
                  }
                } catch (_) {
                  excep = snapshot.data;

                  if (excep.ErrorMessage != null) {
                    ErrorMessage = excep.ErrorMessage;
                    Fluttertoast.showToast(
                        msg: ErrorMessage ?? "null",
                        toastLength: Toast.LENGTH_SHORT);
                    /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);*/
                    return Container();
                  } else {
                    customalertfortoken.showError(context);
                    return Container();
                  }
                }

                facilitieslistmain = snapshot.data.getnearbyfacilitylist;
                for (int i = 0;
                    i < snapshot.data.getnearbyfacilitylist.length;
                    i++) {
                  getfacilities = facilitieslistmain[i];
                }

                return Column(
                  children: <Widget>[
                    Container(
                      color: Colors.blue,
                      child: Container(
                        height: SizeConfig.blockSizeVertical * 18,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          /* image: DecorationImage(
                              image: AssetImage("assets/banner_dropdown.png"),
                              fit: BoxFit.cover),*/
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                            topLeft: Radius.circular(
                                MediaQuery.of(context).size.height * 0.018),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                /* decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.014),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),*/
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.005,
                                    right: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.005,
                                    top: MediaQuery.of(context).size.height *
                                        0.00),
                                // color: Colors.white,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    /*  GestureDetector(
                                      onTap: () async {
                                        setState(() {
                                          getnearbyonclickmarkerdetailsmainlist
                                              .clear();
                                          allMarkers.clear();
                                          myselecteddistance = null;
                                          mysFacilitytype = "bloodbanks";
                                          _customInfoWindowController
                                              .hideInfoWindow();
                                          DoAPICallForFacility();
                                        });
                                      },
                                      child:

                                      Container(
                                        margin: EdgeInsets.only(
                                          left: MediaQuery
                                              .of(context)
                                              .size
                                              .height * 0.002,
                                          right: MediaQuery
                                              .of(context)
                                              .size
                                              .height * 0.002,
                                        ),
                                        child:
                                        Chip(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  topLeft: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  bottomLeft: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  bottomRight: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008))
                                          ),
                                          label: Text('Blood Banks'),
                                          avatar: Image.asset('assets/icon_tint.png',
                                            height: MediaQuery.of(context).size.height * 0.030,
                                          ),
                                          backgroundColor: Color(0xFFFFEFEF),
                                          side: const BorderSide(
                                              color: Color(0xFFCB0000),
                                              width: 0.0),
                                          labelPadding: EdgeInsets.only(
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.005,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                          ),
                                          padding: EdgeInsets.only(
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                          ),
                                        ),
                                      ),
                                    ),*/

                                    GestureDetector(
                                      onTap: () async {
                                        setState(() {
                                          getnearbyonclickmarkerdetailsmainlist
                                              .clear();
                                          allMarkers.clear();
                                          myselecteddistance = null;
                                          mysFacilitytype = "hospitals";
                                          _customInfoWindowController
                                              .hideInfoWindow!();
                                          DoAPICallForFacility();
                                        });
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.008,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.008,
                                        ),
                                        child: Chip(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(
                                                      MediaQuery.of(context).size.height *
                                                          0.008),
                                                  topLeft: Radius.circular(
                                                      MediaQuery.of(context).size.height *
                                                          0.008),
                                                  bottomLeft: Radius.circular(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.008),
                                                  bottomRight: Radius.circular(
                                                      MediaQuery.of(context).size.height * 0.008))),
                                          label: Text('Hospitals'),
                                          avatar: Image.asset(
                                            'assets/icon_hospital.png',
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.030,
                                          ),
                                          backgroundColor: Color(0xFFE5F2FF),
                                          side: const BorderSide(
                                              color: Color(0xFF2169B2),
                                              width: 0.0),
                                          labelPadding: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.000,
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.00,
                                            right: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.005,
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.000,
                                          ),
                                          padding: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.000,
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.00,
                                            right: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.000,
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.000,
                                          ),
                                        ),
                                      ),
                                    ),

                                    /*   GestureDetector(

                                      onTap: () async {
                                        setState(() {
                                          getnearbyonclickmarkerdetailsmainlist
                                              .clear();
                                          allMarkers.clear();
                                          myselecteddistance = null;
                                          mysFacilitytype = "pharmacies";
                                          _customInfoWindowController
                                              .hideInfoWindow();
                                          DoAPICallForFacility();
                                        });
                                      },
                                      child:
                                      Container(
                                        margin: EdgeInsets.only(
                                          left: MediaQuery
                                              .of(context)
                                              .size
                                              .height * 0.008,
                                          right: MediaQuery
                                              .of(context)
                                              .size
                                              .height * 0.008,
                                        ),
                                        child:
                                        Chip(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  topLeft: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  bottomLeft: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008),
                                                  bottomRight: Radius.circular(
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height * 0.008))
                                          ),
                                          label: Text('Pharmacy'),
                                          avatar: Image.asset('assets/icon_Pills.png' ,
                                            height: MediaQuery.of(context).size.height * 0.030,
                                          ),
                                          backgroundColor: Color(0xFFEEFFEF),
                                          side: const BorderSide(
                                              color: Color(0xFF149019),
                                              width: 0.0),
                                          labelPadding: EdgeInsets.only(
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.005,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                          ),
                                          padding: EdgeInsets.only(
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.000,
                                          ),
                                        ),
                                      ),
                                    ),*/
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Container(
                                margin: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.005,
                                    right: MediaQuery.of(context).size.height *
                                        0.005,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.010,
                                    top: MediaQuery.of(context).size.height *
                                        0.0),
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.015,
                                    right: MediaQuery.of(context).size.height *
                                        0.010,
                                    top: MediaQuery.of(context).size.height *
                                        0.00,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.00),
                                // height: SizeConfig.blockSizeVertical * 29,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.height *
                                          0.018),
                                  color: Colors.blue,
                                ),

                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  // mainAxisSize: MainAxisSize.max,
                                  children: [
                                    //SizedBox(height: SizeConfig.blockSizeVertical * 02),

                                    Expanded(
                                      flex: 7,
                                      child: Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.050,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.014),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.015,
                                            right: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.015,
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.005),
                                        // color: Colors.white,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: myselecteddistance,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                      delegate!.Selectdistance,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        getnearbyonclickmarkerdetailsmainlist
                                                            .clear();
                                                        allMarkers.clear();
                                                        myselecteddistance =
                                                            newValue;
                                                        _customInfoWindowController
                                                            .hideInfoWindow!();
                                                        DoAPICallForFacilityWithDistance(
                                                            delegate
                                                                .PleaseSelectFaci);
                                                      });
                                                    },
                                                    items: distancelistmainres?.map(
                                                            (distancelistsfromres) {
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              distancelistsfromres
                                                                          .name !=
                                                                      null
                                                                  ? "${distancelistsfromres.name}"
                                                                  : "Distance Lists",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                distancelistsfromres
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 3,
                                      child: Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.050,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.005,
                                            right: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.00,
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.00),

                                        margin: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.010,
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
                                              0.010,
                                        ),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            gradient: LinearGradient(
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                                stops: [
                                                  0.5,
                                                  0.9
                                                ],
                                                colors: [
                                                  Colors.white,
                                                  Colors.white
                                                ])),
                                        // alignment: Alignment.center,
                                        // height:
                                        // MediaQuery.of(context).size.height * 0.070,

                                        child: TextButton(
                                          onPressed: () async {
                                            setState(() {
                                              // mysFacilitytype = null;
                                              myselecteddistance = null;
                                              getnearbyonclickmarkerdetailsmainlist
                                                  .clear();
                                              allMarkers.clear();
                                              _customInfoWindowController
                                                  .hideInfoWindow!();
                                            });
                                          },
                                          child: Text(delegate!.clear,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Color(0xFF2169B2),
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.016)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

/*
                                Expanded(
                                  flex: 1,
                                  child:


                                  Container(
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        right:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        top:
                                        MediaQuery.of(context).size.height *
                                            0.005,
                                        bottom:
                                        MediaQuery.of(context).size.height *
                                            0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.014),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: mysFacilitytype,
                                                  iconSize:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.040,
                                                  icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.022,
                                                  ),
                                                  hint: Text(
                                                    delegate!.SelectFacility,
                                                    overflow:
                                                    TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {

                                                      getnearbyonclickmarkerdetailsmainlist.clear();
                                                      allMarkers.clear();
                                                      myselecteddistance = null;
                                                      mysFacilitytype = newValue;
                                                      _customInfoWindowController.hideInfoWindow();

                                                      DoAPICallForFacility();
                                                    });
                                                  },
                                                  items: facilitieslistmain
                                                      ?.map(
                                                          (getfacilities) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            getfacilities
                                                                .name !=
                                                                null
                                                                ? "${getfacilities.name}"
                                                                : "Facility Name",
                                                            overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                          ),
                                                          value: getfacilities
                                                              .id
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
                                                      [],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),*/

                            /* Expanded(

                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        right:
                                        MediaQuery.of(context).size.height *
                                            0.065,
                                        top:
                                        MediaQuery.of(context).size.height *
                                            0.005,
                                        bottom:
                                        MediaQuery.of(context).size.height *
                                            0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.014),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselecteddistance,
                                                  iconSize:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.040,
                                                  icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.022,
                                                  ),
                                                  hint: Text(
                                                    delegate!.Selectdistance,
                                                    overflow:
                                                    TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      getnearbyonclickmarkerdetailsmainlist
                                                          .clear();
                                                      allMarkers.clear();
                                                      myselecteddistance = newValue;
                                                      DoAPICallForFacilityWithDistance(
                                                          delegate
                                                              .PleaseSelectFaci);
                                                    });
                                                  },
                                                  items: distancelistmainres?.map(
                                                          (distancelistsfromres) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            distancelistsfromres
                                                                .name !=
                                                                null
                                                                ? "${distancelistsfromres.name}"
                                                                : "Distance Lists",
                                                            overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                          ),
                                                          value:
                                                          distancelistsfromres
                                                              .id
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
                                                      [],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),*/
                          ],
                        ),
                      ),
                    ),

                    Expanded(
                      child:

                          // MyGoogleMapsForNearBy( lat: "14.694136" , lng: "77.599190")),

                          // MyHomePage(nearbymarkerdetails : getnearbyonclickmarkerdetailsmainlist)

                          Stack(
                        children: <Widget>[
                          Container(
                            height: MediaQuery.of(context).size.height - 50.0,
                            width: MediaQuery.of(context).size.width,
                            child: latLng == null
                                ? Container()
                                : GoogleMap(
                                    liteModeEnabled: true, // Lite mode enabled.
                                    initialCameraPosition: CameraPosition(
                                      target: LatLng(
                                          latLng!.latitude, latLng!.longitude),
                                      zoom: 12.0, // Default zoom level.
                                    ),
                                    onTap: (position) {
                                      _customInfoWindowController
                                          .hideInfoWindow!();
                                    },
                                    onCameraMove: (position) {
                                      _customInfoWindowController
                                          .onCameraMove!();
                                    },
                                    onMapCreated:
                                        (GoogleMapController controller) async {
                                      _customInfoWindowController
                                          .googleMapController = controller;
                                    },
                                    markers: Set.from(allMarkers),
                                    mapType: _currentMapType,
                                  ),
                          ),
                          Positioned(
                            bottom: 60.0,
                            right: 10.0,
                            child: Column(
                              children: [
                                FloatingActionButton(
                                  heroTag: "zoom_in",
                                  onPressed: () async {
                                    GoogleMapController controller =
                                        _customInfoWindowController
                                            .googleMapController!;
                                    double currentZoom =
                                        await controller.getZoomLevel();
                                    controller.animateCamera(
                                        CameraUpdate.zoomTo(currentZoom + 1));
                                  },
                                  child: Icon(Icons.zoom_in),
                                ),
                                SizedBox(height: 10.0),
                                FloatingActionButton(
                                  heroTag: "zoom_out",
                                  onPressed: () async {
                                    GoogleMapController controller =
                                        _customInfoWindowController
                                            .googleMapController!;
                                    double currentZoom =
                                        await controller.getZoomLevel();
                                    controller.animateCamera(
                                        CameraUpdate.zoomTo(currentZoom - 1));
                                  },
                                  child: Icon(Icons.zoom_out),
                                ),
                              ],
                            ),
                          ),
                          CustomInfoWindow(
                            controller: _customInfoWindowController,
                            height: MediaQuery.of(context).size.height * 0.205,
                            width: MediaQuery.of(context).size.height * 0.340,
                            offset: MediaQuery.of(context).size.height * 0.060,
                          ),
                        ],
                      ),
                    ),

                    // createListView(context),
                  ],
                );
              }

              return Center(child: CircularProgressIndicator());
            }),
      ),
      bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black,
                blurRadius: 3,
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
                              image:
                                  AssetImage("assets/nearbybottombardark.png"),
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
            selectedItemColor: Colors.blue,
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
            builder: (BuildContext context) => NavigationHomeScreen("Main"),
          ),
          (Route route) => false,
        );
      } else if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("Hospitals"),
          ),
          (Route route) => false,
        );
      } else if (selected == 2) {
        /*Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("GuestNearBy"),
          ),
              (Route route) => false,
        );*/
      } else if (selected == 3) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("ContactUs"),
          ),
          (Route route) => false,
        );
      } else if (selected == 4) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("104"),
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

  void mapCreated(controller) {
    setState(() {
      _controller = controller;
    });
  }

  moveCamera() {
    _controller?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
        target: coffeeShops[0].locationCoords!,
        zoom: 14.0,
        bearing: 45.0,
        tilt: 45.0)));
  }

  void DoAPICallForFacility() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (mysFacilitytype == null) {
          final snackBar = SnackBar(content: Text("Please Select Mode Type"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (mysFacilitytype != "" || mysFacilitytype != null) {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");

          var user = await apiService.getOnlyBloodBankDetailslist(
              latLng!.latitude.toString(),
              latLng!.longitude.toString(),
              mysFacilitytype);

          // var user = await apiService.getOnlyBloodBankDetailslist("14.694136", "77.599190", mysFacilitytype);

          try {
            if (user.getnearbyonclickmarkerdetailsmainlist.isNotEmpty) {
              setState(() {
                getnearbyonclickmarkerdetailsmainlist =
                    user.getnearbyonclickmarkerdetailsmainlist;

                for (int i = 0;
                    i < getnearbyonclickmarkerdetailsmainlist.length;
                    i++) {
                  nearbymarkerdetailsobj =
                      getnearbyonclickmarkerdetailsmainlist[i];
                  getMarkerDetails(nearbymarkerdetailsobj);
                }

                // _customInfoWindowController.hideInfoWindow;

                // customInfoWindow.latLng = null;

                // _customInfoWindowController.dispose();
              });
              progressDialog?.dismiss();
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();

              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          /* if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;

              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }

*/
        }

        /*
        else if (mysFacilitytype == "Hospitals" || mysFacilitytype == "ఆసుపత్రులు") {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");

          var user = await apiService.getOnlyHospitalsDetailslist(
              latLng!.latitude.toString(), latLng.longitude.toString());
          // var user = await apiService.getOnlyHospitalsDetailslist("14.694136", "77.599190");
          getnearbyonclickmarkerdetailsmainlist =
              user.getnearbyonclickmarkerdetailsmainlist;

          if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(
                content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          */ /*     try {
            if (getnearbyonclickmarkerdetailsmainlist.length==0) {
             */ /* */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /* */ /*
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);}
          }
          catch(_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if(errormessage.isNotEmpty)
            {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }*/ /*

          else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;

              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }
        } else if (mysFacilitytype == "Pharmacy" || mysFacilitytype == "ఫార్మసీ") {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getOnlyPharmacyDetailslist(
              latLng!.latitude.toString(), latLng.longitude.toString());
          //  var user = await apiService.getOnlyPharmacyDetailslist("14.694136", "77.599190" );

          getnearbyonclickmarkerdetailsmainlist =
              user.getnearbyonclickmarkerdetailsmainlist;

          if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(
                content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          */ /*  try {
            if (user.getnearbyonclickmarkerdetailsmainlist.isEmpty) {
              setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);}
          }
          catch(_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if(errormessage.isNotEmpty)
            {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }*/ /*

          else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;
              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }

          // Fluttertoast.showToast(msg: "Dr YSR Aarogyasri Scheme Case List", toastLength: Toast.LENGTH_SHORT);
        }*/
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForFacilityWithDistance(String param1) {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (mysFacilitytype == null) {
          final snackBar = SnackBar(content: Text(param1));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (myselecteddistance == null) {
          final snackBar = SnackBar(content: Text("Please Select Distance"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (mysFacilitytype != "" || mysFacilitytype != null) {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getBloodBankDetailsWithDislist(
              latLng!.latitude.toString(),
              latLng!.longitude.toString(),
              myselecteddistance!,
              mysFacilitytype);
          //  var user = await apiService.getBloodBankDetailsWithDislist("14.694136", "77.599190", myselecteddistance.substring(0,2));

          try {
            if (user.getnearbyonclickmarkerdetailsmainlist.isNotEmpty) {
              setState(() {
                getnearbyonclickmarkerdetailsmainlist =
                    user.getnearbyonclickmarkerdetailsmainlist;

                for (int i = 0;
                    i < getnearbyonclickmarkerdetailsmainlist.length;
                    i++) {
                  nearbymarkerdetailsobj =
                      getnearbyonclickmarkerdetailsmainlist[i];
                  getMarkerDetails(nearbymarkerdetailsobj);
                }
              });
              progressDialog?.dismiss();
            }
          } catch (_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if (errormessage!.isNotEmpty) {
              progressDialog?.dismiss();

              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          /*  getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
          if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(
                content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;
              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }*/
        }

        /*
        else if (mysFacilitytype == "Hospitals" || mysFacilitytype == "ఆసుపత్రులు") {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getHospitalsDetailsWithDislist(
              latLng!.latitude.toString(),
              latLng!.longitude.toString(),
              myselecteddistance.substring(0, 2));
          // var user = await apiService.getHospitalsDetailsWithDislist("14.694136", "77.599190", myselecteddistance.substring(0,2) );

          getnearbyonclickmarkerdetailsmainlist =
              user.getnearbyonclickmarkerdetailsmainlist;

          if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(
                content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          */ /*  try {
            if (user.getnearbyonclickmarkerdetailsmainlist.isEmpty) {
              setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);}
          }
          catch(_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if(errormessage.isNotEmpty)
            {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }*/ /*

          else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;
              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }
        } else if (mysFacilitytype == "Pharmacy" || mysFacilitytype == "ఫార్మసీ") {
          getnearbyonclickmarkerdetailsmainlist.clear();
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");
          var user = await apiService.getPharmacyDetailsWithDislist(
              latLng!.latitude.toString(),
              latLng!.longitude.toString(),
              myselecteddistance.substring(0, 2));
          //  var user = await apiService.getPharmacyDetailsWithDislist("14.694136", "77.599190", myselecteddistance.substring(0,2) );

          getnearbyonclickmarkerdetailsmainlist =
              user.getnearbyonclickmarkerdetailsmainlist;

          if (getnearbyonclickmarkerdetailsmainlist.length == 0) {
            */ /* setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });*/ /*
            progressDialog?.dismiss();
            final snackBar = SnackBar(
                content: Text("Facilities Not Available at your Location"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          */ /*try {
            if (user.getnearbyonclickmarkerdetailsmainlist.isEmpty) {
              setState(() {
                getnearbyonclickmarkerdetailsmainlist = user.getnearbyonclickmarkerdetailsmainlist;
                for (int i = 0; i <getnearbyonclickmarkerdetailsmainlist.length; i++) {
                  nearbymarkerdetailsobj = getnearbyonclickmarkerdetailsmainlist[i];
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);}
          }
          catch(_) {
            excep = user;
            String? errormessage = excep.ErrorMessage;
            if(errormessage.isNotEmpty)
            {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }*/ /*

          else {
            setState(() {
              getnearbyonclickmarkerdetailsmainlist =
                  user.getnearbyonclickmarkerdetailsmainlist;
              for (int i = 0;
                  i < getnearbyonclickmarkerdetailsmainlist.length;
                  i++) {
                nearbymarkerdetailsobj =
                    getnearbyonclickmarkerdetailsmainlist[i];
                getMarkerDetails(nearbymarkerdetailsobj);
              }
            });
            progressDialog?.dismiss();
          }

          // Fluttertoast.showToast(msg: "Dr YSR Aarogyasri Scheme Case List", toastLength: Toast.LENGTH_SHORT);
        }*/
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforDistanceLists() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getNearByDistancelist();

        try {
          if (user.getnearbydistancelist.isEmpty) {
            setState(() {
              distancelistmainres = user.getnearbydistancelist;
            });
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String? errormessage = excep.ErrorMessage;
          if (errormessage!.isNotEmpty) {
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          distancelistmainres = user.getnearbydistancelist;
        });
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
