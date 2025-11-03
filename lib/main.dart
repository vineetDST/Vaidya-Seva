import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:ysraarogyasri_app/generated/l10n.dart';
import 'package:ysraarogyasri_app/models/getspecialitiesmain.dart';
import 'package:ysraarogyasri_app/screens/FamilyHealthRecords/DownloadImage/download_service.dart';
import 'package:ysraarogyasri_app/screens/Splash_screens/splashscreen_twold.dart';
import 'package:ysraarogyasri_app/security/root_check.dart';
import 'package:ysraarogyasri_app/services/MyHttpOverrides.dart';
import 'package:ysraarogyasri_app/utils/constants.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

/// Author: KrishnaBabuReddy
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // HttpOverrides.global = new MyHttpOverrides();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.blue[800],
    statusBarIconBrightness: Brightness.light,
  ));

  bool rooted = await RootCheck.isDeviceRooted();
  if (rooted) {
    runApp(RootedApp()); // show warning screen
  } else {
    runApp(


        MultiProvider(providers: [
          ChangeNotifierProvider(
            create: (_) => DownloadService(),
          ),
          ChangeNotifierProvider(
            create: (_) => GetSpecialitiesMain(),
          )
        ], child: MyApp())
    );
  }


}

/*
//  ENABLE BELOW BLOCK TO CROSSCHECK IN Different Android and Ios device
    runApp(
      DevicePreview(
        enabled: !kReleaseMode,
        builder: (BuildContext context) => MyApp(),
      ),
    );
}*/

class MyApp extends StatefulWidget {
  @override
  _MyApp createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  // This widget is the root of your application.

  String? stringValue;

  @override
  void initState() {
    super.initState();
    getSharedPrefs();
  }

  Future<Null> getSharedPrefs() async {
    /* SharedPreferences prefs = await SharedPreferences.getInstance();
    stringValue = prefs.getString('selected_locale') ?? 'te';*/

    stringValue = await UserSecureStorage.getLanguageSelected() ?? 'te';

    setState(() {
      S.load(Locale(stringValue!, ""));
    });
  }

  @override
  Widget build(BuildContext context) {
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: Colors.blue[900],
    // ));

    return MaterialApp(
      title: Constants.appName,
      initialRoute: '/',

      // For Language selection
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        // GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,

      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        highlightColor: Colors.lightBlue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20.5,
            fontWeight: FontWeight.w600,
          ),
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.blue[800], // 🔴 Status bar red
            statusBarIconBrightness: Brightness.light, // icons white
          ),
        ),
      ),

      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },

      home: SplashScreenTwo(),
    );
  }
}

class RootedApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning, color: Colors.red, size: 80),
              SizedBox(height: 20),
              Text(
                "This device is rooted.\nFor security reasons, the app cannot run.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
