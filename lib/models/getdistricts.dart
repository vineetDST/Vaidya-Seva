class GetDistricts {
  String? state;
  String? districtId;
  String? districtname;

  GetDistricts({this.state, this.districtId, this.districtname});

  GetDistricts.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    districtId = json['districtId'];
    districtname = json['districtname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['districtId'] = this.districtId;
    data['districtname'] = this.districtname;
    return data;
  }
}
