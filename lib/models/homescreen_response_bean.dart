class HomeScreenResponseMain {
  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  String? village;
  String? mandal;
  String? district;
  String? state;
  String? cardNumber;
  String? uhid;
  String? familyHeadName;
  String? photoFlag;
  String? familyPhoto;
  String? familyHeadPhotoFlag;
  String? familyHeadEnrollImage;
  List<CardDetails>? cardDetails;
  List<RecentOPCase>? recentOPCase;
  List<RecentIPCase>? recentIPCase;

  HomeScreenResponseMain(
      {this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error,
      this.village,
      this.mandal,
      this.district,
      this.state,
      this.cardNumber,
      this.uhid,
      this.familyHeadName,
      this.photoFlag,
      this.familyPhoto,
      this.familyHeadPhotoFlag,
      this.familyHeadEnrollImage,
      this.cardDetails,
      this.recentOPCase,
      this.recentIPCase});

  HomeScreenResponseMain.fromJson(Map<String, dynamic> json) {
    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];

    village = json['village'];
    mandal = json['mandal'];
    district = json['district'];
    state = json['state'];
    cardNumber = json['cardNumber'];
    uhid = json['uhid'];
    familyHeadName = json['familyHeadName'];
    photoFlag = json['photoFlag'];
    familyPhoto = json['familyPhoto'];
    familyHeadPhotoFlag = json['familyHeadPhotoFlag'];
    familyHeadEnrollImage = json['familyHeadEnrollImage'];
    if (json['cardDetails'] != null) {
      cardDetails = [];
      json['cardDetails'].forEach((v) {
        cardDetails?.add(new CardDetails.fromJson(v));
      });
    }
    if (json['recentOPCase'] != null) {
      recentOPCase = [];
      json['recentOPCase'].forEach((v) {
        recentOPCase?.add(new RecentOPCase.fromJson(v));
      });
    }
    if (json['recentIPCase'] != null) {
      recentIPCase = [];
      json['recentIPCase'].forEach((v) {
        recentIPCase?.add(new RecentIPCase.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['timestamp'] = this.timestamp;
    data['errormessage'] = this.ErrorMessage;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;

    data['village'] = this.village;
    data['mandal'] = this.mandal;
    data['district'] = this.district;
    data['state'] = this.state;
    data['cardNumber'] = this.cardNumber;
    data['uhid'] = this.uhid;
    data['familyHeadName'] = this.familyHeadName;
    data['photoflag'] = this.photoFlag;
    data['familyPhoto'] = this.familyPhoto;
    data['familyHeadPhotoFlag'] = this.familyHeadPhotoFlag;
    data['familyHeadEnrollImage'] = this.familyHeadEnrollImage;
    if (this.cardDetails != null) {
      data['cardDetails'] = this.cardDetails?.map((v) => v.toJson()).toList();
    }
    if (this.recentOPCase != null) {
      data['recentOPCase'] = this.recentOPCase?.map((v) => v.toJson()).toList();
    }
    if (this.recentIPCase != null) {
      data['recentIPCase'] = this.recentIPCase?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CardDetails {
  String? name;
  String? relation;
  String? gender;
  String? dateOfBirth;
  String? status;
  String? cardNumber;
  String? photoFlag;
  String? photo;
  String? bloodGroup;
  String? age;

  CardDetails(
      {this.name,
      this.relation,
      this.gender,
      this.dateOfBirth,
      this.status,
      this.cardNumber,
      this.photoFlag,
      this.photo,
      this.bloodGroup,
      this.age});

  CardDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    relation = json['relation'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    status = json['status'];
    cardNumber = json['cardNumber'];
    photoFlag = json['photoFlag'];
    photo = json['photo'];
    bloodGroup = json['bloodGroup'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['relation'] = this.relation;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['status'] = this.status;
    data['cardNumber'] = this.cardNumber;
    data['photoflag'] = this.photoFlag;
    data['photo'] = this.photo;
    data['bloodGroup'] = this.bloodGroup;
    data['age'] = this.age;
    return data;
  }
  @override
  String toString() {
    return 'CardDetails('
        'name: $name, '
        'relation: $relation, '
        'gender: $gender, '
        'dateOfBirth: $dateOfBirth, '
        'status: $status, '
        'cardNumber: $cardNumber, '
        'photoFlag: $photoFlag, '
        'photo: $photo, '
        'bloodGroup: $bloodGroup, '
        'age: $age'
        ')';
  }
}



class RecentIPCase {
  String? hospName;
  String? caseId;
  String? patientId;
  String? caseNo;
  String? doa;
  String? regdate;
  String? dod;
  String? patientIPOP;
  String? diagnosis;
  String? complaints;
  String? surgery;
  String? amount;
  String? followupDate;
  String? followupAmount;
  String? caseStatus;
  String? respiratoryRate;
  String? respRate;
  String? pulseRate;
  String? pulse;
  String? bpLeft;
  String? bpl;
  String? bpRight;
  String? bpr;
  String? height;
  String? weight;
  String? bmi;
  String? temp;
  String? followupdate;
  String? aasaraAmount;
  String? folupAmount;
  String? operativeFindings;
  String? advice;
  String? name;
  String? temperature;

  RecentIPCase(
      {this.hospName,
      this.caseId,
      this.patientId,
      this.caseNo,
      this.doa,
      this.regdate,
      this.dod,
      this.patientIPOP,
      this.diagnosis,
      this.complaints,
      this.surgery,
      this.amount,
      this.followupDate,
      this.followupAmount,
      this.caseStatus,
      this.respiratoryRate,
      this.respRate,
      this.pulseRate,
      this.pulse,
      this.bpLeft,
      this.bpl,
      this.bpRight,
      this.bpr,
      this.height,
      this.weight,
      this.bmi,
      this.temp,
      this.followupdate,
      this.aasaraAmount,
      this.folupAmount,
      this.operativeFindings,
      this.advice,
      this.name,
      this.temperature});

  RecentIPCase.fromJson(Map<String, dynamic> json) {
    hospName = json['hospName'];
    caseId = json['caseId'];
    patientId = json['patientId'];
    caseNo = json['caseNo'];
    doa = json['doa'];
    regdate = json['regdate'];
    dod = json['dod'];
    patientIPOP = json['patientIPOP'];
    diagnosis = json['diagnosis'];
    complaints = json['complaints'];
    surgery = json['surgery'];
    amount = json['amount'];
    followupDate = json['followupDate'];
    followupAmount = json['followupAmount'];
    caseStatus = json['caseStatus'];
    respiratoryRate = json['respiratoryRate'];
    respRate = json['respRate'];
    pulseRate = json['pulseRate'];
    pulse = json['pulse'];
    bpLeft = json['bpLeft'];
    bpl = json['bpl'];
    bpRight = json['bpRight'];
    bpr = json['bpr'];
    height = json['height'];
    weight = json['weight'];
    bmi = json['bmi'];
    temp = json['temp'];
    followupdate = json['followupdate'];
    aasaraAmount = json['aasaraAmount'];
    folupAmount = json['folupAmount'];
    operativeFindings = json['operativeFindings'];
    advice = json['advice'];
    name = json['name'];
    temperature = json['temperature'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospName'] = this.hospName;
    data['caseId'] = this.caseId;
    data['patientId'] = this.patientId;
    data['caseNo'] = this.caseNo;
    data['doa'] = this.doa;
    data['regdate'] = this.regdate;
    data['dod'] = this.dod;
    data['patientIPOP'] = this.patientIPOP;
    data['diagnosis'] = this.diagnosis;
    data['complaints'] = this.complaints;
    data['surgery'] = this.surgery;
    data['amount'] = this.amount;
    data['followupDate'] = this.followupDate;
    data['followupAmount'] = this.followupAmount;
    data['caseStatus'] = this.caseStatus;
    data['respiratoryRate'] = this.respiratoryRate;
    data['respRate'] = this.respRate;
    data['pulseRate'] = this.pulseRate;
    data['pulse'] = this.pulse;
    data['bpLeft'] = this.bpLeft;
    data['bpl'] = this.bpl;
    data['bpRight'] = this.bpRight;
    data['bpr'] = this.bpr;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['bmi'] = this.bmi;
    data['temp'] = this.temp;
    data['followupdate'] = this.followupdate;
    data['aasaraAmount'] = this.aasaraAmount;
    data['folupAmount'] = this.folupAmount;
    data['operativeFindings'] = this.operativeFindings;
    data['advice'] = this.advice;
    data['name'] = this.name;
    data['temperature'] = this.temperature;
    return data;
  }
  @override
  String toString() {
    return 'PatientCaseDetails('
        'hospName: $hospName, '
        'caseId: $caseId, '
        'patientId: $patientId, '
        'caseNo: $caseNo, '
        'doa: $doa, '
        'regdate: $regdate, '
        'dod: $dod, '
        'patientIPOP: $patientIPOP, '
        'diagnosis: $diagnosis, '
        'complaints: $complaints, '
        'surgery: $surgery, '
        'amount: $amount, '
        'followupDate: $followupDate, '
        'followupAmount: $followupAmount, '
        'caseStatus: $caseStatus, '
        'respiratoryRate: $respiratoryRate, '
        'respRate: $respRate, '
        'pulseRate: $pulseRate, '
        'pulse: $pulse, '
        'bpLeft: $bpLeft, '
        'bpl: $bpl, '
        'bpRight: $bpRight, '
        'bpr: $bpr, '
        'height: $height, '
        'weight: $weight, '
        'bmi: $bmi, '
        'temp: $temp, '
        'followupdate: $followupdate, '
        'aasaraAmount: $aasaraAmount, '
        'folupAmount: $folupAmount, '
        'operativeFindings: $operativeFindings, '
        'advice: $advice, '
        'name: $name, '
        'temperature: $temperature'
        ')';
  }
}

class RecentOPCase {
  String? amount;
  String? surgery;
  String? complaints;
  String? hospName;
  String? caseNo;
  String? caseStatus;
  String? patientId;
  String? caseId;
  String? illness;
  String? pastHistory;
  String? prescription;
  String? habits;
  String? opNumber;
  String? regdate;
  String? weight;
  String? diagnosis;
  String? bmi;
  String? dod;
  String? height;
  String? doa;
  String? patientIPOP;
  String? followupDate;
  String? followupAmount;
  String? respiratoryRate;
  String? respRate;
  String? pulseRate;
  String? pulse;
  String? bpLeft;
  String? bpl;
  String? bpRight;
  String? bpr;
  String? temp;
  String? temperature;

  RecentOPCase(
      {this.amount,
      this.surgery,
      this.complaints,
      this.hospName,
      this.caseNo,
      this.caseStatus,
      this.patientId,
      this.caseId,
      this.illness,
      this.pastHistory,
      this.prescription,
      this.habits,
      this.opNumber,
      this.regdate,
      this.weight,
      this.diagnosis,
      this.bmi,
      this.dod,
      this.height,
      this.doa,
      this.patientIPOP,
      this.followupDate,
      this.followupAmount,
      this.respiratoryRate,
      this.respRate,
      this.pulseRate,
      this.pulse,
      this.bpLeft,
      this.bpl,
      this.bpRight,
      this.bpr,
      this.temp,
      this.temperature});

  RecentOPCase.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    surgery = json['surgery'];
    complaints = json['complaints'];
    hospName = json['hospName'];
    caseNo = json['caseNo'];
    caseStatus = json['caseStatus'];
    patientId = json['patientId'];
    caseId = json['caseId'];
    illness = json['illness'];
    pastHistory = json['pastHistory'];
    prescription = json['prescription'];
    habits = json['habits'];
    opNumber = json['opNumber'];
    regdate = json['regdate'];
    weight = json['weight'];
    diagnosis = json['diagnosis'];
    bmi = json['bmi'];
    dod = json['dod'];
    height = json['height'];
    doa = json['doa'];
    patientIPOP = json['patientIPOP'];
    followupDate = json['followupDate'];
    followupAmount = json['followupAmount'];
    respiratoryRate = json['respiratoryRate'];
    respRate = json['respRate'];
    pulseRate = json['pulseRate'];
    pulse = json['pulse'];
    bpLeft = json['bpLeft'];
    bpl = json['bpl'];
    bpRight = json['bpRight'];
    bpr = json['bpr'];
    temp = json['temp'];
    temperature = json['temperature'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['surgery'] = this.surgery;
    data['complaints'] = this.complaints;
    data['hospName'] = this.hospName;
    data['caseNo'] = this.caseNo;
    data['caseStatus'] = this.caseStatus;
    data['patientId'] = this.patientId;
    data['caseId'] = this.caseId;
    data['illness'] = this.illness;
    data['pastHistory'] = this.pastHistory;
    data['prescription'] = this.prescription;
    data['habits'] = this.habits;
    data['opNumber'] = this.opNumber;
    data['regdate'] = this.regdate;
    data['weight'] = this.weight;
    data['diagnosis'] = this.diagnosis;
    data['bmi'] = this.bmi;
    data['dod'] = this.dod;
    data['height'] = this.height;
    data['doa'] = this.doa;
    data['patientIPOP'] = this.patientIPOP;
    data['followupDate'] = this.followupDate;
    data['followupAmount'] = this.followupAmount;
    data['respiratoryRate'] = this.respiratoryRate;
    data['respRate'] = this.respRate;
    data['pulseRate'] = this.pulseRate;
    data['pulse'] = this.pulse;
    data['bpLeft'] = this.bpLeft;
    data['bpl'] = this.bpl;
    data['bpRight'] = this.bpRight;
    data['bpr'] = this.bpr;
    data['temp'] = this.temp;
    data['temperature'] = this.temperature;
    return data;
  }

  @override
  String toString() {
    return 'CaseDetails('
        'amount: $amount, '
        'surgery: $surgery, '
        'complaints: $complaints, '
        'hospName: $hospName, '
        'caseNo: $caseNo, '
        'caseStatus: $caseStatus, '
        'patientId: $patientId, '
        'caseId: $caseId, '
        'illness: $illness, '
        'pastHistory: $pastHistory, '
        'prescription: $prescription, '
        'habits: $habits, '
        'opNumber: $opNumber, '
        'regdate: $regdate, '
        'weight: $weight, '
        'diagnosis: $diagnosis, '
        'bmi: $bmi, '
        'dod: $dod, '
        'height: $height, '
        'doa: $doa, '
        'patientIPOP: $patientIPOP, '
        'followupDate: $followupDate, '
        'followupAmount: $followupAmount, '
        'respiratoryRate: $respiratoryRate, '
        'respRate: $respRate, '
        'pulseRate: $pulseRate, '
        'pulse: $pulse, '
        'bpLeft: $bpLeft, '
        'bpl: $bpl, '
        'bpRight: $bpRight, '
        'bpr: $bpr, '
        'temp: $temp, '
        'temperature: $temperature'
        ')';
  }
}
