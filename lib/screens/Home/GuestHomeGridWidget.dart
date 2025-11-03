import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/guest_home_gridview_bean.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/utils/SizeConfigGlobal.dart';

class GuestHomeGridWidget extends StatefulWidget {
  @override
  _GuestHomeGridWidgetState createState() => _GuestHomeGridWidgetState();
}

class _GuestHomeGridWidgetState extends State<GuestHomeGridWidget> {
  List<GuestHomeGridViewBean> _list = [];
  String? locale;

  selectById(String id) {
    this._list.forEach((GuestHomeGridViewBean guestHomeGridViewBean) {
      guestHomeGridViewBean.selected = false;
      if (guestHomeGridViewBean.id == id) {
        guestHomeGridViewBean.selected = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    locale = Intl.getCurrentLocale();
    final delegate = S.of(context);

    _list = [
      new GuestHomeGridViewBean(delegate!.SchemeCoverage, 'assets/schemes.svg',
          Colors.blue, false, 4.3),
      // new GuestHomeGridViewBean(delegate!.healthcamps , 'assets/nearbys.svg', Colors.blue[600], false, 4.3),

      new GuestHomeGridViewBean(
          // 'Hospitals','assets/hospital_1.svg', Colors.greenAccent, true, 4.3),
          delegate!.Hospitals,
          'assets/hospitalss.svg',
          Colors.blue,
          true,
          4.3),
      new GuestHomeGridViewBean(
          delegate!.Nearby, 'assets/campss.svg', Colors.blue, false, 4.3),
      new GuestHomeGridViewBean(delegate!.ContactUs, 'assets/contactuss.svg',
          Colors.blue, false, 4.3),
      new GuestHomeGridViewBean(
          delegate!.FAQs, 'assets/faqss.svg', Colors.blue, false, 4.3),
      // new GuestHomeGridViewBean(delegate!.OnlyBoardOfTrustees , 'assets/trustee.svg', Colors.brown, false, 4.3),
      /* new GuestHomeGridViewBean('Adidas', 'img/logo-10.svg', Colors.blueAccent, false, 4.3),
      new GuestHomeGridViewBean('Crocs', 'img/logo-11.svg', Colors.redAccent, false, 4.3),*/
    ];

//     return StaggeredGridView.countBuilder(
//       primary: false,
//       shrinkWrap: true,
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).size.height * 0.022,
//         left: MediaQuery.of(context).size.height * 0.007,
//         right: MediaQuery.of(context).size.height * 0.007,
//       ),
//       crossAxisCount:
//           MediaQuery.of(context).orientation == Orientation.portrait ? 3 : 4,
//       itemCount: _list.length,
//       itemBuilder: (BuildContext context, int index) {
//         GuestHomeGridViewBean item = _list.elementAt(index);
//         return InkWell(
//           onTap: () {
//             if (index == 0) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestSchemeBenefits"),
//                 ),
//                 (Route route) => false,
//               );
//             } else

//             /* if (index == 0) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestHealthCamps"),
//                 ),
//                     (Route route) => false,
//               );
//             } else */

//             if (index == 1) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestHospitals"),
//                 ),
//                 (Route route) => false,
//               );
//             } else if (index == 2) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestNearBy"),
//                 ),
//                 (Route route) => false,
//               );
//             } else if (index == 3) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestContactUs"),
//                 ),
//                 (Route route) => false,
//               );
//             } else if (index == 4) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestFAQs"),
//                 ),
//                 (Route route) => false,
//               );
//             } else if (index == 6) {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (BuildContext context) =>
//                       NavigationHomeScreen("GuestBoardOfTrustees"),
//                 ),
//                 (Route route) => false,
//               );
//             }

//             // Fluttertoast.showToast(msg: "Clicked on Forgot Password ", toastLength: Toast.LENGTH_SHORT);
//           },
//           child: Stack(
//             alignment: AlignmentDirectional.topCenter,
//             children: <Widget>[
//               Container(
//                 margin:
//                     EdgeInsets.all(MediaQuery.of(context).size.height * 0.003),
//                 alignment: AlignmentDirectional.topCenter,
//                 padding:
//                     EdgeInsets.all(MediaQuery.of(context).size.height * 0.018),
//                 width: SizeConfig.blockSizeVertical * 16,
//                 height: SizeConfig.blockSizeVertical * 16,
//                 decoration: BoxDecoration(
//                     border: Border.all(
//                       color: Color(0xFFB7E2FF),
//                       width: MediaQuery.of(context).size.height * 0.00,
//                     ),
//                     borderRadius: BorderRadius.circular(
//                         MediaQuery.of(context).size.height * 0.013),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.blue,
//                         blurRadius: 10.0,
//                         // spreadRadius: 1,
//                       ),
//                     ],

//                     /* boxShadow: [
//                       BoxShadow(
//                           color: Theme.of(context).hintColor.withOpacity(0.10),
//                           // offset: Offset(0, 4),
//                           blurRadius: MediaQuery.of(context).size.height * 0.013)
//                     ],*/

//                     gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Color(0xFF2169B2),
//                           Color(0xFF18A0FB),
//                         ])),
//                 child:

//                     /*  Container(
//                   // height: SizeConfig.blockSizeVertical * 12,
//                   width: SizeConfig.blockSizeHorizontal * 17,
//                   decoration: BoxDecoration(
//                       image: DecorationImage(
//                           image: AssetImage("assets/camps.png"),
//                           fit: BoxFit.cover)),
//                 ),*/

//                     Hero(
//                   tag: item.id,
//                   child: SvgPicture.asset(
//                     item.logo,
//                     color: Colors.white,
//                     height: SizeConfig.blockSizeHorizontal * 18,
//                     width: SizeConfig.blockSizeHorizontal * 18,
//                   ),
//                 ),
//               ),

//               /*   Positioned(
//                 right: -50,
//                 bottom: -100,
//                 child: Container(
//                   */ /*width: 220,
//                   height: 220,*/ /*
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(150),
//                   ),
//                 ),
//               ),*/
//               /*  Positioned(
//                 left: -30,
//                 top: -60,
//                 child: Container(
//                 */ /*  width: 120,
//                   height: 120,*/ /*
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(150),
//                   ),
//                 ),
//               ),*/
//               Container(
//                 margin: EdgeInsets.only(
//                     top: MediaQuery.of(context).size.height * 0.135,
//                     bottom: MediaQuery.of(context).size.height * 0.014),
//                 padding: EdgeInsets.symmetric(
//                     vertical: MediaQuery.of(context).size.height * 0.00,
//                     horizontal: MediaQuery.of(context).size.height * 0.00),
//                 width: MediaQuery.of(context).size.width * 0.220,
//                 height: MediaQuery.of(context).size.height * 0.050,
//                 decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Color(0xFFCEE6FF),
//                           Color(0xFFEFF7FF),
//                           Color(0xFFFFFFFF),
//                         ]),
//                     borderRadius: BorderRadius.circular(6),
//                     border: Border.all(
//                       color: Color(0xFFB7E2FF),
//                       width: MediaQuery.of(context).size.height * 0.002,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                           color: Theme.of(context).hintColor.withOpacity(0.15),
//                           offset: Offset(0, 0),
//                           blurRadius:
//                               MediaQuery.of(context).size.height * 0.013)
//                     ]),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     Text(
//                       item.name,
//                       style: TextStyle(
//                         color: Color(0xFF2169B2),
//                         // fontWeight: FontWeight.bold,
//                         fontSize: MediaQuery.of(context).size.height * 0.012,
//                       ),
//                       maxLines: 1,
//                       softWrap: false,
//                       overflow: TextOverflow.fade,
//                     ),
//                     /*  Row(
//                       children: <Widget>[
//                         // The title of the product
//                         Expanded(
//                           child: Text(
//                             '${brand.products.length} Products',
//                             style: Theme.of(context).textTheme.body1,
//                             overflow: TextOverflow.fade,
//                             softWrap: false,
//                           ),
//                         ),
//                         Icon(
//                           Icons.star,
//                           color: Colors.amber,
//                           size: 18,
//                         ),
//                         Text(
//                           brand.rate.toString(),
//                           style: Theme.of(context).textTheme.body2,
//                         )
//                       ],
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                     ),*/
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
// //                  staggeredTileBuilder: (int index) => new StaggeredTile.fit(index % 2 == 0 ? 1 : 2),
//       staggeredTileBuilder: (int index) => new StaggeredTile.fit(1),
//       mainAxisSpacing: 15.0,
//       crossAxisSpacing: 15.0,
//     );
    return StaggeredGrid.count(
      crossAxisCount:
          MediaQuery.of(context).orientation == Orientation.portrait ? 3 : 4,
      mainAxisSpacing: 15.0,
      crossAxisSpacing: 15.0,
      children: List.generate(_list.length, (index) {
        GuestHomeGridViewBean item = _list.elementAt(index);
        return StaggeredGridTile.fit(
          crossAxisCellCount: 1,
          child: InkWell(
            onTap: () {
              if (index == 0) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestSchemeBenefits"),
                  ),
                  (Route route) => false,
                );
              } else if (index == 1) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestHospitals"),
                  ),
                  (Route route) => false,
                );
              } else if (index == 2) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestNearBy"),
                  ),
                  (Route route) => false,
                );
              } else if (index == 3) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestContactUs"),
                  ),
                  (Route route) => false,
                );
              } else if (index == 4) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestFAQs"),
                  ),
                  (Route route) => false,
                );
              } else if (index == 6) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        NavigationHomeScreen("GuestBoardOfTrustees"),
                  ),
                  (Route route) => false,
                );
              }
            },
            child: Stack(
              alignment: AlignmentDirectional.topCenter,
              children: <Widget>[
                Container(
                  margin: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.003),
                  alignment: AlignmentDirectional.topCenter,
                  padding: EdgeInsets.all(
                      MediaQuery.of(context).size.height * 0.018),
                  width: SizeConfig.blockSizeVertical * 16,
                  height: SizeConfig.blockSizeVertical * 16,
                  decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFB7E2FF),
                        width: MediaQuery.of(context).size.height * 0.00,
                      ),
                      borderRadius: BorderRadius.circular(
                          MediaQuery.of(context).size.height * 0.013),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue,
                          blurRadius: 10.0,
                        ),
                      ],
                      gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF2169B2),
                            Color(0xFF18A0FB),
                          ])),
                  child: Hero(
                    tag: item.id,
                    child: SvgPicture.asset(
                      item.logo,
                      color: Colors.white,
                      height: SizeConfig.blockSizeHorizontal * 18,
                      width: SizeConfig.blockSizeHorizontal * 18,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.135,
                      bottom: MediaQuery.of(context).size.height * 0.014),
                  padding: EdgeInsets.symmetric(
                      vertical: MediaQuery.of(context).size.height * 0.00,
                      horizontal: MediaQuery.of(context).size.height * 0.00),
                  width: MediaQuery.of(context).size.width * 0.220,
                  height: MediaQuery.of(context).size.height * 0.050,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFCEE6FF),
                            Color(0xFFEFF7FF),
                            Color(0xFFFFFFFF),
                          ]),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: Color(0xFFB7E2FF),
                        width: MediaQuery.of(context).size.height * 0.002,
                      ),
                      boxShadow: [
                        BoxShadow(
                            color:
                                Theme.of(context).hintColor.withOpacity(0.15),
                            offset: Offset(0, 0),
                            blurRadius:
                                MediaQuery.of(context).size.height * 0.013)
                      ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        item.name!,
                        style: TextStyle(
                          color: Color(0xFF2169B2),
                          fontSize: MediaQuery.of(context).size.height * 0.011,
                        ),
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
