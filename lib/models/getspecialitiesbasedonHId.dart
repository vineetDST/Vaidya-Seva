class GetSpecialitiesBasedonHId {
  String? city;
  String? mitraPhone1;
  String? mitraPhone2;
  String? mitraPhone3;
  String? specialityId;
  String? specialityName;
  String? longtitude;
  String? lattitude;
  String? mitraName;
  String? district;
  String? hospContactNo;
  String? hospContactPerson;
  String? hospId;
  String? hospName;

  GetSpecialitiesBasedonHId(
      {this.city,
      this.mitraPhone1,
      this.mitraPhone2,
      this.mitraPhone3,
      this.specialityId,
      this.specialityName,
      this.longtitude,
      this.lattitude,
      this.mitraName,
      this.district,
      this.hospContactNo,
      this.hospContactPerson,
      this.hospId,
      this.hospName});

  GetSpecialitiesBasedonHId.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    mitraPhone1 = json['mitraPhone1'];
    mitraPhone2 = json['mitraPhone2'];
    mitraPhone3 = json['mitraPhone3'];
    specialityId = json['specialityId'];
    specialityName = json['specialityName'];
    longtitude = json['longtitude'];
    lattitude = json['lattitude'];
    mitraName = json['mitraName'];
    district = json['district'];
    hospContactNo = json['hospContactNo'];
    hospContactPerson = json['hospContactPerson'];
    hospId = json['hospId'];
    hospName = json['hospName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['city'] = this.city;
    data['mitraPhone1'] = this.mitraPhone1;
    data['mitraPhone2'] = this.mitraPhone2;
    data['mitraPhone3'] = this.mitraPhone3;
    data['specialityId'] = this.specialityId;
    data['specialityName'] = this.specialityName;
    data['longtitude'] = this.longtitude;
    data['lattitude'] = this.lattitude;
    data['mitraName'] = this.mitraName;
    data['district'] = this.district;
    data['hospContactNo'] = this.hospContactNo;
    data['hospContactPerson'] = this.hospContactPerson;
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    return data;
  }
}
