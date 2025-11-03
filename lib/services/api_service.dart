import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:ysraarogyasri_app/models/Procedure_categorylist.dart';
import 'package:ysraarogyasri_app/models/Procedure_subcategorylist.dart';
import 'package:ysraarogyasri_app/models/Procedure_typelist.dart';
import 'package:ysraarogyasri_app/models/campdisplayfinallistmain.dart';
import 'package:ysraarogyasri_app/models/cardutilization_singlerecord_detail.dart';
import 'package:ysraarogyasri_app/models/displaycardfinallistmain.dart';
import 'package:ysraarogyasri_app/models/displaycasefinallistmain.dart';
import 'package:ysraarogyasri_app/models/displayfinallistmain.dart';
import 'package:ysraarogyasri_app/models/encrypt_beforeSubmit.dart';
import 'package:ysraarogyasri_app/models/family_detailslist_main.dart';
import 'package:ysraarogyasri_app/models/forgot_password_bean.dart';
import 'package:ysraarogyasri_app/models/get_mronlinedetails.dart';
import 'package:ysraarogyasri_app/models/get_online_familydetailslist.dart';
import 'package:ysraarogyasri_app/models/getboardtrusees.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhealthcamp.dart';
import 'package:ysraarogyasri_app/models/getdistrictsmainforhospital.dart';
import 'package:ysraarogyasri_app/models/gethospitalcountrylist.dart';
import 'package:ysraarogyasri_app/models/getspecialitiesmain.dart';
import 'package:ysraarogyasri_app/models/getspecialitiesmainbasedonHId.dart';
import 'package:ysraarogyasri_app/models/guestlogin_request.dart';
import 'package:ysraarogyasri_app/models/guestlogin_response.dart';
import 'package:ysraarogyasri_app/models/homescreen_response_bean.dart';
import 'package:ysraarogyasri_app/models/hospital_mithra_contactnumber.dart';
import 'package:ysraarogyasri_app/models/investigation_details_main.dart';
import 'package:ysraarogyasri_app/models/logout_response.dart';
import 'package:ysraarogyasri_app/models/nearby_onmarkerClick_details.dart';
import 'package:ysraarogyasri_app/models/nearbydistancelist.dart';
import 'package:ysraarogyasri_app/models/nearbyfacilitieslistmain.dart';
import 'package:ysraarogyasri_app/models/procedurelist.dart';
import 'package:ysraarogyasri_app/models/reset_password_request.dart';
import 'package:ysraarogyasri_app/models/reset_password_response.dart';
import 'package:ysraarogyasri_app/models/submit_loginwithOtp_response_bean.dart';
import 'package:ysraarogyasri_app/models/submit_phone_userid_response.dart';
import 'package:ysraarogyasri_app/models/submit_uhid_aadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidAadhaarPhonewithOtp_Response.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaarPhone_response_bean.dart';
import 'package:ysraarogyasri_app/models/verify_register_uhidandAadhaar_response_bean.dart';
import 'package:ysraarogyasri_app/services/exceptionshandle.dart';
import 'package:ysraarogyasri_app/utils/user_secure_storage.dart';

import '../models/GetMandalListMain.dart';

class APIService {
  //Pre - prod------------------->>>>>>>>>>

  String AaragyasriBaseUrl =
      "https://uat.drntrvaidyaseva.ap.gov.in/DrNTRVaidyaSeva/";
  // String AaragyasriBaseUrl = "https://uat.ysraarogyasri.ap.gov.in/ysraarogyasri/";
  // String AaragyasriBaseUrl = "https://115.124.110.121/ysraarogyasri/";
  // String AaragyasriBaseUrl = "http://103.249.98.139/ysraarogyasri/";
  // String AaragyasriBaseUrl = "http://103.249.98.139/ysraarogyasri/";
  // String AaragyasriBaseUrl = "http://172.31.99.15:8080/ysraarogyasri/";

  //Prod ----------------------->>>>>>>>>>>

  // String AaragyasriBaseUrl = "https://api-mob.ysraarogyasri.ap.gov.in/ysraarogyasri/";
  // String AaragyasriBaseUrl = "https://mob-app.drntrvaidyaseva.ap.gov.in/ysraarogyasri/";
  // After TDP Government -- ssl config done
  // http://10.48.19.62:8080/DrNTRVaidyaSeva/oauth/token

  // String AaragyasriBaseUrl = "https://api-mob.drntrvaidyaseva.ap.gov.in/DrNTRVaidyaSeva/";

  //           String AaragyasriBaseUrl = "http://115.124.110.101/ysraarogyasri/";
  //           String AaragyasriBaseUrl = "http://115.124.110.171/ysraarogyasri/";
  //           String AaragyasriBaseUrl = "https://115.124.110.121/ysraarogyasri/";
  //           String AaragyasriBaseUrl = "https://115.124.110.220/ysraarogyasri/";

  // NOTE : Change base url in ViewInvestigationsScreen respectively.

  String? accesstokenValue;
  String? useridvalue;

  String? wapcardValue;
  String? lanselectedValue;

  Future submitGuestlogin(GuestLoginRequestModel guestlrequestModel) async {
    var requestUrl = AaragyasriBaseUrl + 'login/guestLogin';

    final response = await http.post(Uri.parse(requestUrl),
        body: guestlrequestModel.toJson());
    if (response.statusCode == 200) {
      var newres = GuestLoginResponseModel.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres = GuestLoginResponseModel.fromJson(json.decode(response.body));
      return newres;
    }
  }

/*

         Future submitGuestlogin( GuestLoginRequestModel guestlrequestModel ) async {
           var requestUrl = AaragyasriBaseUrl + 'login/guestLogin';

           await checkSSL(requestUrl.toString()).then((value) async {
                 if (value) {

           final response = await http.post(Uri.parse(requestUrl), body: guestlrequestModel.toJson() );
           if (response.statusCode == 200 ) {
             var newres = GuestLoginResponseModel.fromJson(json.decode(response.body ));
             return newres;
           } else {
             var newres = GuestLoginResponseModel.fromJson(json.decode(response.body ));
             return newres;
           }

                 }
                   },);

         }

*/

//-1st
  Future submitForEncrypt(String useridVal) async {
    var requestUrl = AaragyasriBaseUrl + 'asritpatient/encrypt';
    var newbody = jsonEncode({"uidNo": useridVal});

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres = EncryptBeforeSubmit.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres = EncryptBeforeSubmit.fromJson(json.decode(response.body));
      return newres;
    }
  }

//0st
  Future submitcheckmobileUserID(String useridVal) async {
    var requestUrl = AaragyasriBaseUrl + 'login/sendUidOtp';
    var newbody = jsonEncode({
      "houseHoldCardNo": useridVal,
      "actionType": "checkmobile",
    });

    // print(useridVal);

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres =
          SubmitPhoneUserIDResponseModel.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres =
          SubmitPhoneUserIDResponseModel.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //1st
  Future submitUserID(String houseHoldCardNoVal) async {
    var requestUrl = AaragyasriBaseUrl + 'login/sendUidOtp';
    var newbody = jsonEncode({
      "houseHoldCardNo": houseHoldCardNoVal,
      "actionType": "login",
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres =
          SubmitUHIDAadhaarResponseModel.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres =
          SubmitUHIDAadhaarResponseModel.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //2nd
  Future submitloginwithOtp(
      String houseHoldCardNoVal, String otpval, String txnval) async {
    var requestUrl = AaragyasriBaseUrl + 'login/verifyotp';

    var newbody = jsonEncode({
      "houseHoldCardNo": houseHoldCardNoVal,
      "actionType": "login",
      "otp": otpval,
      "txn": txnval
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres =
          SubmitLoginWithOTPResponseModel.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres =
          SubmitLoginWithOTPResponseModel.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //3rd
  Future verifyLoginUHIDandAadhaar(
      String houseHoldCardNoVal, String UhidNumVal) async {
    var requestUrl = AaragyasriBaseUrl + 'login/sendUidOtp';

    var newbody = jsonEncode({
      "houseHoldCardNo": houseHoldCardNoVal,
      "actionType": "verifyregister",
      "uidNo": UhidNumVal
    });

    // print("--> Needed");
    // print(houseHoldCardNoVal);
    // print(UhidNumVal);
    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres = VerifyRegisterUHIDandAadhaarResponseModel.fromJson(
          json.decode(response.body));
      return newres;
    } else {
      var newres = VerifyRegisterUHIDandAadhaarResponseModel.fromJson(
          json.decode(response.body));
      return newres;
    }
  }

  //4th
  Future verifyLoginUHIDandAadhaarandPhone(
      String houseHoldCardNoVal, String UhidNumVal, String MobNumVal) async {
    var requestUrl = AaragyasriBaseUrl + 'login/sendUidOtp';

    var newbody = jsonEncode({
      "houseHoldCardNo": houseHoldCardNoVal,
      "actionType": "register",
      "uidNo": UhidNumVal,
      "mobileNumber": MobNumVal
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres = VerifyRegisterUHIDandAadhaarPhoneResponseModel.fromJson(
          json.decode(response.body));
      return newres;
    } else {
      var newres = VerifyRegisterUHIDandAadhaarPhoneResponseModel.fromJson(
          json.decode(response.body));
      return newres;
    }
  }

  //5th
  Future verifyLoginUHIDandAadhaarandPhonewithOtp(String houseHoldCardNoVal,
      String otpval, String UhidNumVal, String MobNumVal) async {
    var requestUrl = AaragyasriBaseUrl + 'login/verifyotp';

    var newbody = jsonEncode({
      "houseHoldCardNo": houseHoldCardNoVal,
      "actionType": "register",
      "otp": otpval,
      "uidNo": UhidNumVal,
      "mobileNumber": MobNumVal
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
        },
        body: newbody);

    if (response.statusCode == 200) {
      var newres =
          VerifyRegisterUHIDandAadhaarPhonewithOtpResponseModel.fromJson(
              json.decode(response.body));
      // print(json.encode(response.body));
      return newres;
    } else {
      var newres =
          VerifyRegisterUHIDandAadhaarPhonewithOtpResponseModel.fromJson(
              json.decode(response.body));
      return newres;
    }
  }

  Future PerfrormLogOutAction() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl + 'mhealth/logout';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      var newres = LogOutResponseModel.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres = LogOutResponseModel.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future submitdetailstochangepassword(
      String usernamevalue, String aadhaarnumbervalue) async {
    var requestUrl = AaragyasriBaseUrl +
        'login/forgotPassword' +
        '?' +
        "userName" +
        '=' +
        usernamevalue +
        "&aadharNo" +
        '=' +
        aadhaarnumbervalue;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      var newres = ForgotPasswordResponse.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres = ForgotPasswordResponse.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future submitresetpassword(
      ResetPasswordRequestModel resetpassrequestModel) async {
    var requestUrl = AaragyasriBaseUrl + 'login/changePassword';
    final response = await http.post(Uri.parse(requestUrl),
        body: resetpassrequestModel.toJson());
    if (response.statusCode == 200) {
      var newres = ResetPasswordResponse.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres = ResetPasswordResponse.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //================ Card Search ==========================================================>>>>>>>>>>>

  Future getehsdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl +
        'patient/cardInfo/EHS?type=EMP' +
        "&cardNo" +
        '=' +
        cardnumber;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getWJHSdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl +
        'patient/cardInfo/WJHS?' +
        "cardNo" +
        '=' +
        cardnumber;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getPensionerdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl +
        'patient/cardInfo/EHS?type=EMP' +
        "&cardNo" +
        '=' +
        cardnumber;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

//==================CASE SEARCH SERVICES===================================================================================

  Future getEHScasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl +
        'patient/caseInfo/ehs' +
        '?' +
        "caseId" +
        '=' +
        caseidnumber;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getWJHScasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = AaragyasriBaseUrl +
        'patient/caseInfo/WJHS' +
        '?' +
        "caseId" +
        '=' +
        caseidnumber;
    var response1 = await http.get(Uri.parse(requestUrl));
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }
  //=====================HOSPITAL SEARCH SERVICES=============================================================================

  Future getdistrictslistbystate(String stateid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var districturl = AaragyasriBaseUrl +
        'miscellaneous/districts/' +
        stateid +
        '/' +
        lanselectedValue!;

    // var districturl = AaragyasriBaseUrl + 'miscellaneous/districts/en' ;

    var response1 = await http.get(Uri.parse(districturl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetDistrictMainForHospitals newdistres =
          GetDistrictMainForHospitals.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newdistres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newdistres;
    }
  }

  Future getSpecialitylist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl = AaragyasriBaseUrl +
        'miscellaneous/specialities' +
        '/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetSpecialitiesMain newspecialitiesres =
          GetSpecialitiesMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getStatelist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl =
        AaragyasriBaseUrl + 'miscellaneous/states' + '/' + lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetHospitalCountryListMain newshospitalcountylistres =
          GetHospitalCountryListMain.fromJson(json.decode(response1.body));
      return newshospitalcountylistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getMandallist(String districtId) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl = AaragyasriBaseUrl +
        'miscellaneous/mandals/' +
        districtId +
        '/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetMandalListMain newshospitalcountylistres =
          GetMandalListMain.fromJson(json.decode(response1.body));
      return newshospitalcountylistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getSpecialitylistbasedonHId(String hospitalid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesbasedonHIdurl = AaragyasriBaseUrl +
        'miscellaneous/hospSpeciality/' +
        hospitalid +
        '/' +
        lanselectedValue!;
    var response1 =
        await http.get(Uri.parse(specialitiesbasedonHIdurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetSpecialitiesMainBasedonHId newspecialitiesres =
          GetSpecialitiesMainBasedonHId.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getHospitalslistondistrict(String myselecteddistrict) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var gethospitalsurl = AaragyasriBaseUrl +
        'miscellaneous/getHospitals/' +
        myselecteddistrict +
        '/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getHospitalslistonmandal(String myselectedmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var gethospitalsurl = AaragyasriBaseUrl +
        'miscellaneous/getHospitalswithMandal/' +
        myselectedmandal +
        '/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getHospitalslistondistrictonspeciality(
      String myselecteddistrict, String myselectedspeciality) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';

    var gethospitalsurl = AaragyasriBaseUrl +
        'miscellaneous/getHospitals/' +
        myselecteddistrict +
        '/' +
        lanselectedValue! +
        "?specialityId=" +
        myselectedspeciality;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getHospitalslistonmandalspeciality(
      String myselectedmandal, String myselectedspeciality) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';

    //https://uat.ysraarogyasri.ap.gov.in/ysraarogyasri/miscellaneous/hospitalsByMandalSp/5074/M14/tel
    var gethospitalsurl = AaragyasriBaseUrl +
        'miscellaneous/hospitalsByMandalSp/' +
        myselectedmandal +
        '/' +
        myselectedspeciality +
        "/" +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<HospitalContactNumber> GetMithracontactNumber(
      String hospitalid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl = AaragyasriBaseUrl +
        'miscellaneous/mitraContactDetails' +
        '?' +
        "hospId" +
        "=" +
        hospitalid;
    final response = await http.get(Uri.parse(requestUrl));
    if (response.statusCode == 200) {
      HospitalContactNumber newres =
          HospitalContactNumber.fromJson(json.decode(response.body));
      return newres;
    } else {
      HospitalContactNumber newres =
          HospitalContactNumber.fromJson(json.decode(response.body));
      return newres;
    }
  }

//====================Health Camps========================================================================>

  Future getDistrictlist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl =
        AaragyasriBaseUrl + 'miscellaneous/districts/6/' + lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetDistrictMainForHealthCamp newdistricts =
          GetDistrictMainForHealthCamp.fromJson(json.decode(response1.body));
      return newdistricts;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CampHospitalsDetailslist(String locvalue) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/healthcamps/' +
        locvalue +
        "/" +
        lanselectedValue!;
    var response1 = await http.get(
      Uri.parse(getdetailsurl),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json; charset=utf-8',
        'Authorization': 'Bearer $accesstokenValue',
      },
    );
    if (response1.statusCode == 200) {
      CampDisplayFinalListMain newres =
          CampDisplayFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

//====================Home Screen========================================================================>

  Future GetHomeScreenDetails(String employeeid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl = AaragyasriBaseUrl +
        'ehfpatient/getPatientDetails?' +
        "empId" +
        "=" +
        employeeid;

    var response = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response.statusCode == 200) {
      HomeScreenResponseMain newres =
          HomeScreenResponseMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      HomeScreenResponseMain newres =
          HomeScreenResponseMain.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future GetHomeScreenDetailsMain(String userCardNum_Val) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var requestUrl = AaragyasriBaseUrl +
        'asritpatient/getPatientDetails/' +
        lanselectedValue!;

    var newbody = jsonEncode({"houseHoldCardNo": userCardNum_Val});

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response.statusCode == 200) {
      HomeScreenResponseMain newres =
          HomeScreenResponseMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      HomeScreenResponseMain newres =
          HomeScreenResponseMain.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //====================Family Health Records Screen========================================================================>

  Future getFamilyDetailslist(String usernameid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // wapcardValue = prefs.getString('userCardNum_Value') ?? '';
    wapcardValue = await UserSecureStorage.getUserCardNumval() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var familydetailsurl = AaragyasriBaseUrl +
        '/asritfamilycs/details/' +
        wapcardValue! +
        "/lanselectedValue";
    var response1 = await http.get(Uri.parse(familydetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetFamilyDetailsMain newres =
          GetFamilyDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getFamilyDetailslistMain(String usernameid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // wapcardValue = prefs.getString('userCardNum_Value') ?? '';
    wapcardValue = await UserSecureStorage.getUserCardNumval() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var familydetailsurl = AaragyasriBaseUrl +
        'asritpatient/getFamilyDetails/' +
        lanselectedValue!;

    var newbody = jsonEncode({"houseHoldCardNo": wapcardValue});

    final response1 = await http.post(Uri.parse(familydetailsurl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      GetFamilyDetailsMain newres =
          GetFamilyDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getCardUtilizationRecorddetails(
      String employeeid, String Cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var requestUrl = AaragyasriBaseUrl +
        'ehfpatient/getHealthCardRecords?' +
        "empId" +
        "=" +
        employeeid +
        '&' +
        "cardNo" +
        "=" +
        Cardnumber +
        "/" +
        lanselectedValue!;

    var response = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response.statusCode == 200) {
      CardUtilizationRecordsDetails newres =
          CardUtilizationRecordsDetails.fromJson(json.decode(response.body));
      return newres;
    } else {
      CardUtilizationRecordsDetails newres =
          CardUtilizationRecordsDetails.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future getCardUtilizationRecorddetailsMain(
      String employeeid, String Cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // wapcardValue = prefs.getString('userCardNum_Value') ?? '';
    wapcardValue = await UserSecureStorage.getUserCardNumval() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var requestUrl = AaragyasriBaseUrl +
        'asritpatient/getHealthCardRecords/' +
        lanselectedValue!;

    var newbody = jsonEncode({"houseHoldCardNo": Cardnumber});

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response.statusCode == 200) {
      CardUtilizationRecordsDetails newres =
          CardUtilizationRecordsDetails.fromJson(json.decode(response.body));
      return newres;
    } else {
      CardUtilizationRecordsDetails newres =
          CardUtilizationRecordsDetails.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future getViewInvestigationsDetailslist(
      String wapcardValue1, String Casenumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    // wapcardValue = prefs.getString('userCardNum_Value') ?? '';
    wapcardValue = await UserSecureStorage.getUserCardNumval() ?? '';
    var familydetailsurl =
        AaragyasriBaseUrl + 'asritpatient/getInvestigationRecords';

    var newbody = jsonEncode({
      "houseHoldCardNo": wapcardValue,
      "caseId": Casenumber,
      "lang": lanselectedValue
    });

    final response1 = await http.post(Uri.parse(familydetailsurl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json; charset=utf-8',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      GetInvestigationDetailsMain newres =
          GetInvestigationDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

//====================Medical Reimbursement Screen========================================================================>

  Future getOnlineFamilyDetailsDetailslist(String UsernameVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var familydetailsurl = AaragyasriBaseUrl +
        'mr/getFamilyDetails?' +
        "userName" +
        "=" +
        UsernameVal;
    var response1 = await http.get(Uri.parse(familydetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetOnlineFamilyDetailsDetailsMain newres =
          GetOnlineFamilyDetailsDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOnlineMRDetailslist(
      String EnrollnameVal, String UsernameVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var familydetailsurl = AaragyasriBaseUrl +
        'mr/getMrDetails/online?' +
        "enrollName" +
        "=" +
        EnrollnameVal +
        '&' +
        "userName" +
        "=" +
        UsernameVal;
    var response1 = await http.get(Uri.parse(familydetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetMrOnlineDetailsMain newres =
          GetMrOnlineDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOfflineMRDetailslist(String MrNumVAL, String UsernameVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var familydetailsurl = AaragyasriBaseUrl +
        'mr/getMrDetails/offline?' +
        "mrId" +
        "=" +
        MrNumVAL +
        '&' +
        "userName" +
        "=" +
        UsernameVal;
    var response1 = await http.get(Uri.parse(familydetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetMrOnlineDetailsMain newres =
          GetMrOnlineDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

//====================Near By Facilities Screen========================================================================>

  /* Future getOnlyBloodBankDetailslist(String LatitudeVal, String Longitudeval ) async {
    var getdetailsurl = AaragyasriBaseUrl + 'miscellaneous/nearby/bloodbanks/'  + LatitudeVal + '/'   + Longitudeval  +  "/" + "5"  ;
    var response1 = await http.get(getdetailsurl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',}
    );
    if (response1.statusCode == 200 ) {
      GetNearByOnclickMarkerDetailsMain newres = GetNearByOnclickMarkerDetailsMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getNearByFacilitylist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl =
        AaragyasriBaseUrl + 'miscellaneous/nearby' + '/' + lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetNearByFacilitiesListMain newfacilitieslistres =
          GetNearByFacilitiesListMain.fromJson(json.decode(response1.body));
      return newfacilitieslistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getNearByDistancelist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var specialitiesurl =
        AaragyasriBaseUrl + 'miscellaneous/nearbyKM' + '/' + lanselectedValue!;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetNearByDistanceListMain newdistancelists =
          GetNearByDistanceListMain.fromJson(json.decode(response1.body));
      return newdistancelists;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOnlyHospitalsDetailslist(
      String LatitudeVal, String Longitudeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/hospitals/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        "10" +
        "/" +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getHospitalsDetailsWithDislist(
      String LatitudeVal, String Longitudeval, String DistanceVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/hospitals/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        DistanceVal +
        "/" +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue'
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOnlyBloodBankDetailslist(
      String LatitudeVal, String Longitudeval, String facilitytype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/' +
        facilitytype +
        '/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        "10" +
        "/" +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getBloodBankDetailsWithDislist(String LatitudeVal, String Longitudeval,
      String DistanceVal, String selFacility) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';

    /* var getdetailsurl =
        "https://api-mob.ysraarogyasri.ap.gov.in/ysraarogyasri/miscellaneous/nearby/hospitals/16.290699/80.426922/10/tel";
*/
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/' +
        selFacility +
        '/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        DistanceVal +
        '/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue'
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOnlyPharmacyDetailslist(
      String LatitudeVal, String Longitudeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/pharmacies/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        "10";
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue'
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getPharmacyDetailsWithDislist(
      String LatitudeVal, String Longitudeval, String DistanceVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    var getdetailsurl = AaragyasriBaseUrl +
        'miscellaneous/nearby/pharmacies/' +
        LatitudeVal +
        '/' +
        Longitudeval +
        "/" +
        DistanceVal;
    var response1 = await http.get(Uri.parse(getdetailsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue'
    });
    if (response1.statusCode == 200) {
      GetNearByOnclickMarkerDetailsMain newres =
          GetNearByOnclickMarkerDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getBoardOfTrusttes() async {
    /* SharedPreferences prefs = await SharedPreferences.getInstance();
    accesstokenValue = prefs.getString('Access_token') ?? '';*/
    // useridValue = prefs.getString('user_id') ?? '';
    useridvalue = await UserSecureStorage.getUsername() ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    //http://103.249.98.139/ysraarogyasri/miscellaneous/getBoardOfTrustee

    var boardoftrusttes = AaragyasriBaseUrl + 'miscellaneous/getBoardOfTrustee';
    var response1 = await http.get(Uri.parse(boardoftrusttes), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetBoardOfTrusteees resboardoftruste =
          GetBoardOfTrusteees.fromJson(json.decode(response1.body));
      return resboardoftruste;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  //========================= Procedure Search=======================================>

//http://103.249.98.139/ysraarogyamithra/miscellaneous/getProcedure/asri

  Future getProcedurelist(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridvalue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl =
        AaragyasriBaseUrl + 'miscellaneous/getProcedure/' + schemetype;

    /* // working default values
    var newbody = (
        {
          "category": "",
          "subCategory": "",
          "procedure": "",
          "asaraFlag": "",
          "procedureType": ""
        });*/

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accesstokenValue',
      },
      // encoding: Encoding.getByName('utf-8'),
    );
    if (response.statusCode == 200) {
      ProcedureListMain newres =
          ProcedureListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future ProcedureCategoryList(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var proccateurl =
        AaragyasriBaseUrl + 'miscellaneous/getCategory/' + schemetype;
    var response1 = await http.get(Uri.parse(proccateurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProcedurecategoryListMain occupationrefres =
          ProcedurecategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future GetProcedureSubCategoryList(
      String schemetype, String categorycode) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var proccateurl = AaragyasriBaseUrl +
        'miscellaneous/getSubCategory/' +
        schemetype +
        "/" +
        categorycode;
    // var proccateurl = BaseUrl + 'miscellaneous/getSubCategory/asri/S7'  ;
    var response1 = await http.get(Uri.parse(proccateurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProceduresubcategoryListMain occupationrefres =
          ProceduresubcategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getProcedurelistwithfilters(
      String schemetype,
      String Loadmoreval,
      String categorytype,
      String subcategorytype,
      String aasaraflag,
      String proceduretype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridvalue = await UserSecureStorage.getUsername() ?? '';

    // http://103.249.98.139/ysraarogyamithra/miscellaneous/getProcedure/asri?category=&subCategory=&asaraFlag=&procedureType=

    //With Pagination
    var requestUrl = AaragyasriBaseUrl +
        'miscellaneous/getProcedure/' +
        schemetype +
        "/" +
        Loadmoreval +
        "/" +
        "10" +
        "?" +
        "category=" +
        categorytype +
        "&subCategory=" +
        subcategorytype +
        "&asaraFlag=" +
        aasaraflag +
        "&procedureType=" +
        proceduretype;

    //WithOut Pagination
    // var requestUrl = AaragyasriBaseUrl + 'miscellaneous/getProcedure/' + schemetype + "?" + "category="  + categorytype  + "&subCategory="  + subcategorytype + "&asaraFlag="  + aasaraflag  + "&procedureType="  + proceduretype ;

    /* // working default values
    var newbody = (
        {
          "category": "",
          "subCategory": "",
          "procedure": "",
          "asaraFlag": "",
          "procedureType": ""
        });*/

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accesstokenValue',
      },
      // encoding: Encoding.getByName('utf-8'),
    );
    if (response.statusCode == 200) {
      ProcedureListMain newres =
          ProcedureListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

// ------------------------------------ Treatment Search Based on Language ------------------->

  Future ProcedureCategoryListLan(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var proccateurl = AaragyasriBaseUrl +
        'miscellaneous/getSpecialityList/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(proccateurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProcedurecategoryListMain occupationrefres =
          ProcedurecategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future GetProcedureSubCategoryListLan(
      String schemetype, String categorycode) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var proccateurl = AaragyasriBaseUrl +
        'miscellaneous/getSubSpecialityList/' +
        categorycode +
        "/" +
        lanselectedValue!;
    // var proccateurl = BaseUrl + 'miscellaneous/getSubCategory/asri/S7'  ;
    var response1 = await http.get(Uri.parse(proccateurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProceduresubcategoryListMain occupationrefres =
          ProceduresubcategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future ProcedureTypeListLan(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';
    var proccateurl = AaragyasriBaseUrl +
        'miscellaneous/getTreatmentTypes/' +
        lanselectedValue!;
    var response1 = await http.get(Uri.parse(proccateurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProcedureTypeListMain occupationrefres =
          ProcedureTypeListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getProcedurelistwithfiltersLan(
      String schemetype,
      String Loadmoreval,
      String categorytype,
      String subcategorytype,
      String treatmenttypeval,
      String searchedval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridvalue = await UserSecureStorage.getUsername() ?? '';
    lanselectedValue = await UserSecureStorage.getLanguageSelected() ?? 'tel';

    // http://103.249.98.139/ysraarogyamithra/miscellaneous/getProcedure/asri?category=&subCategory=&asaraFlag=&procedureType=

    //With Pagination
    var requestUrl = AaragyasriBaseUrl + 'miscellaneous/getTreatment/' +
        lanselectedValue! +
        "/" +
        Loadmoreval +
        "/" +
        "10" +
        "?" +
        "speciality=" +
        categorytype +
        "&subSpeciality=" +
        subcategorytype +
        "&treatmentType=" +
        treatmenttypeval +
        "&procedureSearch=" +
        searchedval;

    // print("requestUrl: $requestUrl");

    //WithOut Pagination
    // var requestUrl = AaragyasriBaseUrl + 'miscellaneous/getProcedure/' + schemetype + "?" + "category="  + categorytype  + "&subCategory="  + subcategorytype + "&asaraFlag="  + aasaraflag  + "&procedureType="  + proceduretype ;

    /* // working default values
    var newbody = (
        {
          "category": "",
          "subCategory": "",
          "procedure": "",
          "asaraFlag": "",
          "procedureType": ""
        });*/

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json; charset=utf-8',
        'Authorization': 'Bearer $accesstokenValue',
      },
      // encoding: Encoding.getByName('utf-8'),
    );

    // print("response.statusCode getTreatment: ${response.statusCode}");
    //print(response.body);
    if (response.statusCode == 200) {
      ProcedureListMain newres =
          ProcedureListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }
}
