/*
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path/path.dart';
import 'package:ysraarogyasri_app/navigation/navigation_home_screen.dart';
import 'package:ysraarogyasri_app/screens/Login_screen/login_screen.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';


class PDFViewerPage extends StatefulWidget {
  final File file;

  const PDFViewerPage({
    Key? key,
    required this.file,
  }) : super(key: key);

  @override
  _PDFViewerPageState createState() => _PDFViewerPageState();
}

class _PDFViewerPageState extends State<PDFViewerPage> {
  PDFViewController controller;
  int pages = 0;
  int indexPage = 0;
  String? LoggedValue;
  String? LoggedGuestValue;



  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {

    // SharedPreferences prefs = await SharedPreferences.getInstance();

    final prefUserLoggedInvalue = await UserSecureStorage.getIfLogged() ?? 'NO';
    final prefGuestUserLoggedInvalue = await UserSecureStorage.getIfGuestLogged() ?? 'NO';

    setState(() {

      LoggedValue = prefUserLoggedInvalue;
      LoggedGuestValue = prefGuestUserLoggedInvalue;

*/ /*LoggedValue = prefs.getString('check_loggedin') ?? 'NO' ;
      LoggedGuestValue = prefs.getString('check_Guestloggedin') ?? 'NO' ;*/ /**/ /*


    });
  }

  @override
  Widget build(BuildContext context) {
    final name = basename(widget.file.path);
    final text = '${indexPage + 1} of $pages';

    return WillPopScope(
      // ignore: missing_return
      onWillPop: () async {

        if(LoggedValue == "YES" )
        {
          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Main"),), (Route route) => false,);
        }else
        {
          if(LoggedGuestValue == "YES" )
          {
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
              builder: (BuildContext context) => NavigationHomeScreen("Hospitals"),), (Route route) => false,);
          }else{
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => LoginScreen()),
                    (Route<dynamic> route) => false);
          }
        }

      },

      child: Scaffold(
        appBar: AppBar(
          title: Text("Scheme Benefits"),
          // centerTitle: true,
          actions: pages >= 2
              ? [
            Center(child: Text(text)),
            IconButton(
              icon: Icon(Icons.chevron_left, size: 32),
              onPressed: () {
                final page = indexPage == 0 ? pages : indexPage - 1;
                controller.setPage(page);
              },
            ),
            IconButton(
              icon: Icon(Icons.chevron_right, size: 32),
              onPressed: () {
                final page = indexPage == pages - 1 ? 0 : indexPage + 1;
                controller.setPage(page);
              },
            ),
          ]
              : null,
        ),
        body: PDFView(
          filePath: widget.file.path,
          // autoSpacing: false,
          // swipeHorizontal: true,
          // pageSnap: false,
          // pageFling: false,
          onRender: (pages) => setState(() => this.pages = pages),
          onViewCreated: (controller) =>
              setState(() => this.controller = controller),
          onPageChanged: (indexPage, _) =>
              setState(() => this.indexPage = indexPage),
        ),
      ),
    );
  }
}
*/
