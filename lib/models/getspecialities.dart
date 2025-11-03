class GetSpecialities {
  String? crDt;
  String? disActiveYn;
  String? disMainName;
  String? surgOrder;
  String? disMainId;
  String? lstUpdDt;
  String? lstUpdUsr;
  String? langId;
  String? crtUsr;

  GetSpecialities(
      {this.crDt,
      this.disActiveYn,
      this.disMainName,
      this.surgOrder,
      this.disMainId,
      this.lstUpdDt,
      this.lstUpdUsr,
      this.langId,
      this.crtUsr});

  GetSpecialities.fromJson(Map<String, dynamic> json) {
    crDt = json['crDt'];
    disActiveYn = json['disActiveYn'];
    disMainName = json['disMainName'];
    surgOrder = json['surgOrder'];
    disMainId = json['disMainId'];
    lstUpdDt = json['lstUpdDt'];
    lstUpdUsr = json['lstUpdUsr'];
    langId = json['langId'];
    crtUsr = json['crtUsr'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['crDt'] = this.crDt;
    data['disActiveYn'] = this.disActiveYn;
    data['disMainName'] = this.disMainName;
    data['surgOrder'] = this.surgOrder;
    data['disMainId'] = this.disMainId;
    data['lstUpdDt'] = this.lstUpdDt;
    data['lstUpdUsr'] = this.lstUpdUsr;
    data['langId'] = this.langId;
    data['crtUsr'] = this.crtUsr;
    return data;
  }
}
