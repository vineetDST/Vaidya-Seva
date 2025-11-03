class CardUtilizationRecordsDetails {
  String? timestamp;
  String? ErrorMessage;
  String? details;
  int? code;
  String? error;

  String? utilizedAmount;
  String? availableAmount;
  List<UtilizationCaseDetails>? healthCardRecords;

  CardUtilizationRecordsDetails(
      {this.timestamp,
      this.ErrorMessage,
      this.details,
      this.code,
      this.error,
      this.utilizedAmount,
      this.availableAmount,
      this.healthCardRecords});

  CardUtilizationRecordsDetails.fromJson(Map<String, dynamic> json) {
    timestamp = json['timestamp'];
    ErrorMessage = json['errormessage'];
    details = json['details'];
    code = json['code'];
    error = json['error'];

    utilizedAmount = json['utilizedAmount'];
    availableAmount = json['availableAmount'];

    if (json['healthCardRecords'] != null) {
      healthCardRecords = [];
      json['healthCardRecords'].forEach((v) {
        healthCardRecords!.add(new UtilizationCaseDetails.fromJson(v));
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

    data['utilizedAmount'] = this.utilizedAmount;
    data['availableAmount'] = this.availableAmount;

    if (this.healthCardRecords != null) {
      data['utilizationCaseDetails'] =
          this.healthCardRecords?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UtilizationCaseDetails {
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
  String? name;
  String? temp;
  String? followupdate;
  String? aasaraAmount;
  String? folupAmount;
  String? operativeFindings;
  String? advice;
  String? temperature;

  UtilizationCaseDetails(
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
      this.name,
      this.temp,
      this.followupdate,
      this.aasaraAmount,
      this.folupAmount,
      this.operativeFindings,
      this.advice,
      this.temperature});

  UtilizationCaseDetails.fromJson(Map<String, dynamic> json) {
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
    name = json['name'];
    temp = json['temp'];
    followupdate = json['followupdate'];
    aasaraAmount = json['aasaraAmount'];
    folupAmount = json['folupAmount'];
    operativeFindings = json['operativeFindings'];
    advice = json['advice'];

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
    data['name'] = this.name;
    data['temp'] = this.temp;
    data['followupdate'] = this.followupdate;
    data['aasaraAmount'] = this.aasaraAmount;
    data['folupAmount'] = this.folupAmount;
    data['operativeFindings'] = this.operativeFindings;
    data['advice'] = this.advice;

    data['temperature'] = this.temperature;
    return data;
  }
}
