


import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
// import 'package:flutter_share/flutter_share.dart';
import 'package:share_plus/share_plus.dart';

class ShareToOtherApp {


  // static Future<void> share() async {
  //   await FlutterShare.share(

  //      /* title: 'Example share',
  //       text: 'Example share text',
  //       linkUrl: 'https://flutter.dev/',
  //       chooserTitle: 'Example Chooser Title'*/


  //       /*title: 'AarogyaSri Mobile App',
  //       text: 'Please Install App',
  //       linkUrl: 'https://play.google.com/store/apps/details?id=com.sritindiapvtltd.ysraarogyasri_app/',
  //       chooserTitle: 'Example Chooser Title'*/



  //       title: 'AarogyaSri Trust',
  //       text: 'Please find',
  //       linkUrl: 'https://www.ysraarogyasri.ap.gov.in/',
  //       chooserTitle: 'Example Chooser Title'


  //   );
  // }

  static Future<void> share() async {
  const String text = 'Please find\nhttps://www.drntrvaidyaseva.ap.gov.in/';
  await Share.share(
    text,
    subject: 'AarogyaSri Trust',
  );
}

 /* Future<void> shareFile() async {
    List<dynamic> docs = await DocumentsPicker.pickDocuments;
    if (docs == null || docs.isEmpty) return null;

    await FlutterShare.shareFile(
      title: 'Example share',
      text: 'Example share text',
      filePath: docs[0] as String,
    );
  }*/



}