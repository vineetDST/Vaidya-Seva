import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import 'package:location/location.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';
import 'package:ysraarogyasri_app/testing/coffee_model.dart';

class MyHomePage extends StatefulWidget {
  List<GetNearByOnclickMarkerDetails> nearbymarkerdetails;

  MyHomePage({Key? key, required this.nearbymarkerdetails}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  GoogleMapController? _controller;

  List<Marker> allMarkers = [];
  Set<Circle> _circles = HashSet<Circle>();
  static LatLng? latLng;
  bool loading = true;
  GetNearByOnclickMarkerDetails nearbymarkerdetailsobj =
      new GetNearByOnclickMarkerDetails();

  @override
  initState() {
    getLocation();
    _setCircles();
    getMarkerDetails();

    super.initState();

    /* coffeeShops.forEach((element) async {
      allMarkers.add(Marker(
          markerId: MarkerId(element.shopName),
          draggable: false,
          icon:  await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(94, 94)), 'assets/hosp.png'),
          infoWindow: InfoWindow(
              title: element.shopName, snippet: element.address  + element.shopName),
          position: element.locationCoords));
    });*/

    /*  coffeeShops.forEach((element) async {
      allMarkers.add(Marker(
          markerId: MarkerId(element.shopName),
          draggable: false,
          icon:  await BitmapDescriptor.fromAssetImage(
              ImageConfiguration(size: Size(94, 94)), 'assets/hosp.png'),
          infoWindow: InfoWindow(
              title: element.shopName, snippet: element.address  + element.shopName),
          position: element.locationCoords));
    });*/
  }

  getMarkerDetails() async {
    for (int i = 0; i < widget.nearbymarkerdetails.length; i++) {
      nearbymarkerdetailsobj = widget.nearbymarkerdetails[i];

      double latitudeval = double.parse(nearbymarkerdetailsobj.latitude!);
      double longitudeval = double.parse(nearbymarkerdetailsobj.longitude!);

      allMarkers.add(Marker(
          markerId: MarkerId(nearbymarkerdetailsobj.name!),
          draggable: false,
          icon: await BitmapDescriptor.fromAssetImage(
              ImageConfiguration(size: Size(94, 94)), 'assets/hosp.png'),
          infoWindow: InfoWindow(
              title: nearbymarkerdetailsobj.name,
              snippet: nearbymarkerdetailsobj.district),
          onTap: () {},
          position: LatLng(latitudeval, longitudeval)));
    }
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      print(currentLocation.latitude);
      print(currentLocation.longitude);
      setState(() {
        latLng = LatLng(currentLocation.latitude!, currentLocation.longitude!);
      });
      print("getLocation:$latLng");
      _onAddMarkerButtonPressed(latLng!);
      loading = false;
    });
  }

  void _onAddMarkerButtonPressed(LatLng latLng) {
    setState(() {
      allMarkers.add(Marker(
        markerId: MarkerId("111"),
        position: latLng,
        // position:  LatLng(14.694136, 77.599190),
        icon: BitmapDescriptor.defaultMarker,
      ));
    });
  }

  void _setCircles() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      setState(() {
        _circles.add(
          Circle(
              circleId: CircleId("0"),
              center:
                  LatLng(currentLocation.latitude!, currentLocation.longitude!),
              radius: 9000,
              strokeWidth: 2,
              fillColor: Color.fromRGBO(102, 51, 153, .5)),
        );
      });
      print("getLocation:$latLng");
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // allMarkers.clear();
    getMarkerDetails();

    return Scaffold(
        /*  appBar: AppBar(
          title: Text('Maps'),
          centerTitle: true,
        ),*/
        body: Stack(
      children: <Widget>[
        Container(
          height: MediaQuery.of(context).size.height - 50.0,
          width: MediaQuery.of(context).size.width,
          child: latLng == null
              ? Container()
              : GoogleMap(
                  gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>[
                    new Factory<OneSequenceGestureRecognizer>(
                      () => new EagerGestureRecognizer(),
                    ),
                  ].toSet(),
                  initialCameraPosition: CameraPosition(
                      // target: LatLng(latLng!.latitude, latLng!.longitude), zoom: 12.0),
                      target: LatLng(14.694136, 77.599190),
                      zoom: 12.0),
                  circles: _circles,
                  markers: Set.from(allMarkers),
                  onMapCreated: mapCreated,
                ),
        ),
      ],
    ));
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
}
