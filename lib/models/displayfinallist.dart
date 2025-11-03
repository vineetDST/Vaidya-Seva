class GetFinalList {
  String? district;
  String? hospContactNo;
  String? hospContactPerson;
  String? hospId;
  String? hospName;
  String? mitraPhone1;
  String? city;
  String? mitraPhone2;
  String? mitraPhone3;
  String? specialityId;
  String? specialityName;
  String? longtitude;
  String? lattitude;
  String? mitraName;

  GetFinalList(
      {this.district,
      this.hospContactNo,
      this.hospContactPerson,
      this.hospId,
      this.hospName,
      this.mitraPhone1,
      this.city,
      this.mitraPhone2,
      this.mitraPhone3,
      this.specialityId,
      this.specialityName,
      this.longtitude,
      this.lattitude,
      this.mitraName});

  GetFinalList.fromJson(Map<String, dynamic> json) {
    district = json['district'];
    hospContactNo = json['hospContactNo'];
    hospContactPerson = json['hospContactPerson'];
    hospId = json['hospId'];
    hospName = json['hospName'];
    mitraPhone1 = json['mitraPhone1'];
    city = json['city'];
    mitraPhone2 = json['mitraPhone2'];
    mitraPhone3 = json['mitraPhone3'];
    specialityId = json['specialityId'];
    specialityName = json['specialityName'];
    longtitude = json['longtitude'];
    lattitude = json['lattitude'];
    mitraName = json['mitraName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['district'] = this.district;
    data['hospContactNo'] = this.hospContactNo;
    data['hospContactPerson'] = this.hospContactPerson;
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    data['mitraPhone1'] = this.mitraPhone1;
    data['city'] = this.city;
    data['mitraPhone2'] = this.mitraPhone2;
    data['mitraPhone3'] = this.mitraPhone3;
    data['specialityId'] = this.specialityId;
    data['specialityName'] = this.specialityName;
    data['longtitude'] = this.longtitude;
    data['lattitude'] = this.lattitude;
    data['mitraName'] = this.mitraName;
    return data;
  }
}
