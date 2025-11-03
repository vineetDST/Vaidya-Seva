class GetBoardOfTrusteees {
  final List<GetTrusteeDetails>? getboardoftrustees;

  GetBoardOfTrusteees({
    this.getboardoftrustees,
  });

  factory GetBoardOfTrusteees.fromJson(List<dynamic> parsedJson) {
    List<GetTrusteeDetails> getboardoftrusteestemp = [];
    getboardoftrusteestemp =
        parsedJson.map((i) => GetTrusteeDetails.fromJson(i)).toList();

    return new GetBoardOfTrusteees(getboardoftrustees: getboardoftrusteestemp);
  }
}

class GetTrusteeDetails {
  String? imagePath;
  String? imageFlag;
  String? base64Img;
  String? tseqNo;
  String? tname;
  String? tbranchName;
  String? tdsgnName;

  GetTrusteeDetails({
    this.imagePath,
    this.imageFlag,
    this.base64Img,
    this.tseqNo,
    this.tname,
    this.tbranchName,
    this.tdsgnName,
  });

  GetTrusteeDetails.fromJson(Map<String, dynamic> json) {
    imagePath = json['imagePath'];
    imageFlag = json['imageFlag'];
    base64Img = json['base64Img'];
    tseqNo = json['tseqNo'];
    tname = json['tname'];
    tbranchName = json['tbranchName'];
    tdsgnName = json['tdsgnName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['imagePath'] = this.imagePath;
    data['imageFlag'] = this.imageFlag;
    data['base64Img'] = this.base64Img;
    data['tseqNo'] = this.tseqNo;
    data['tname'] = this.tname;
    data['tbranchName'] = this.tbranchName;
    data['tdsgnName'] = this.tdsgnName;

    return data;
  }
}
