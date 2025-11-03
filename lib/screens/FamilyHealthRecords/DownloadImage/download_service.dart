import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:ysraarogyasri_app/models/submit_phone_userid_response.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

import 'download_dialog.dart';

enum DownloadTaskStatus {
  STARTING,
  DOWNLOADING,
  DONE,
  FAILED,
}

class DownloadService extends ChangeNotifier {
  int percent = 0;
  DownloadTaskStatus status = DownloadTaskStatus.STARTING;
  File? downloadedFile;
  String? accesstokenValue;
  String? wapcardValue;
  // String folderName = 'AarogyaSri View Investigations Folder';		// Change to suit the task at hand

  String folderName = 'Vaidya Seva Investigations Folder';

  Future<void> downloadFile({
    required BuildContext context,
    required String url,
    required String filename,
    required String fileExtension,
    bool openAfterDownload = true,
  }) async {
    // Reset the vars from previous task.
    int downloaded = 0;
    status = DownloadTaskStatus.STARTING;
    percent = 0;
    downloadedFile = null;

    showDownloadProgressDialog(context);

    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    wapcardValue = await UserSecureStorage.getUserCardNumval() ?? '';

    // accesstokenValue =     "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX25hbWUiOiJ5c3JhaGN0Iiwic2NvcGUiOlsicmVhZCIsIndyaXRlIiwidHJ1c3QiXSwid2FwQ2FyZE5vIjoiWVNSQUhDVCIsImV4cCI6MTYzNzczODQ5MSwiYXV0aG9yaXRpZXMiOlsiUk9MRV9VU0VSIl0sImp0aSI6IjNhMDM3MmYzLWI0YjEtNDI3Ny1iYmEyLTVhM2NkYmE2NmZiMSIsImNsaWVudF9pZCI6InlzcmFoY3QtY2xpZW50In0.LcY7lbdKBlz-Wa5BxzEoAM4slAOk6yHS1wq-8F3MLAI" ;

/*

    var httpClient = http.Client();
    var request = new http.Request('GET', Uri.parse(url), );
    var response = httpClient.send(request);

*/

    /*
    Future submitcheckmobileUserID( String useridVal ) async {
      //Pre-prod
      // var requestUrl = "http://103.249.98.139/ysraarogyasri/asritpatient/viewAttachment" ;

      //prod
      var requestUrl = "http://115.124.110.171/ysraarogyasri/asritpatient/viewAttachment" ;
      var newbody = jsonEncode(
          {
            "storagePath": url,
            "houseHoldCardNo": wapcardValue,
          });
      var response =  await http.post(requestUrl,  headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json; charset=utf-8',
        'Authorization': 'Bearer $accesstokenValue',}, body:newbody );

      if (response.statusCode == 200 ) {

      } else {

      }
    }

*/

    // Almost worked with header.
    var httpClient = http.Client();
    var request = new http.Request(
      'POST',
      Uri.parse(url),
    );
    request.headers['Accept'] = 'application/json';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Authorization'] = 'Bearer $accesstokenValue';
    print(request);
    var response = httpClient.send(request);
    print(response);

/*


    // Almost worked with header and body.
    var httpClient = http.Client();
    var request = new http.Request('POST', Uri.parse("http://103.249.98.139/ysraarogyasri/asritpatient/viewAttachment"), );
    request.headers['Accept'] = 'application/json';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Authorization'] = '$accesstokenValue';
    request.body = json.encode({
      "storagePath": url,
      "houseHoldCardNo": wapcardValue,
    });
    print(request);
    var response = httpClient.send(request);
    print(response);

*/

    /* var httpClient = http.Client();
    var request = new http.Request('GET', Uri.parse(url), );
    request.headers[HttpHeaders.CONTENT_TYPE] = 'application/json';
    request.headers[HttpHeaders.AUTHORIZATION] = accesstokenValue;
    print(request);
    var response = httpClient.send(request);*/

/*

    var responsewithtoken = await http.get(url, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });





    final responseWithTok = http.get(url,
        headers: {HttpHeaders.contentTypeHeader: "application/json", HttpHeaders.authorizationHeader: "Bearer $accesstokenValue"});


*/

    // This will only work on Android.
    // Use path_provider when platform is iOS.
    Directory directory = Directory("/storage/emulated/0/$folderName");

    List<List<int>> chunks = [];

    response.asStream().listen((http.StreamedResponse r) {
      final int? totalLength = r.contentLength;

      if (totalLength == null || totalLength <= 0) {
        // Handle unknown content length safely
        status = DownloadTaskStatus.FAILED;
        Fluttertoast.showToast(
          msg: "Failed to download: Unknown content length",
          toastLength: Toast.LENGTH_LONG,
        );
        return;
      }

      r.stream.listen(
        (List<int> chunk) {
          status = DownloadTaskStatus.DOWNLOADING;

          chunks.add(chunk);
          downloaded += chunk.length;

          percent = (downloaded / totalLength * 100).ceil();
          print('downloadPercentage: $percent');

          notifyListeners();
        },
        onDone: () async {
          debugPrint('downloadPercentage: ${downloaded / totalLength * 100}');

          try {
            directory.createSync();

            final file = File('${directory.path}/$filename');
            final Uint8List bytes = Uint8List(totalLength);
            int offset = 0;

            for (List<int> chunk in chunks) {
              bytes.setRange(offset, offset + chunk.length, chunk);
              offset += chunk.length;
            }

            await file.writeAsBytes(bytes);

            status = DownloadTaskStatus.DONE;
            downloadedFile = file;

            notifyListeners();

            if (openAfterDownload) {
              Fluttertoast.showToast(
                msg: "Record downloaded at Vaidya Seva Investigations Folder",
                toastLength: Toast.LENGTH_LONG,
              );

              Navigator.pop(context);
            }
          } on FileSystemException catch (e) {
            status = DownloadTaskStatus.FAILED;
            notifyListeners();
            print("File system error: ${e.message}");
          }
        },
      );
    });
  }

  // Future<bool> checkPermission() async {
  //   var status = await Permission.storage.status;

  //   if (status.isUndetermined || status.isDenied) {
  //     // Don't have permission yet
  //     if (await Permission.storage.shouldShowRequestRationale) {
  //       return await Permission.storage.request().isGranted;
  //     } else {
  //       return await Permission.storage.request().isGranted;
  //     }
  //   } else {
  //     return status.isGranted;
  //   }
  // }
  Future<bool> checkPermission() async {
    var status = await Permission.storage.status;

    if (status == PermissionStatus.denied ||
        status == PermissionStatus.restricted ||
        status == PermissionStatus.limited ||
        status == PermissionStatus.permanentlyDenied) {
      // Optionally show rationale (usually for Android)
      if (await Permission.storage.shouldShowRequestRationale) {
        // Show custom explanation dialog/snackbar if needed
      }

      // Request permission
      return await Permission.storage.request().isGranted;
    }

    // Permission already granted
    return status.isGranted;
  }

  Future<String> createFolder(String cow) async {
    final folderName = cow;
    final path = Directory("storage/$folderName");
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }
    if ((await path.exists())) {
      return path.path;
    } else {
      path.create();
      return path.path;
    }
  }
}
